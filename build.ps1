[CmdletBinding()]
param(
    [string]$Course,
    [string]$Fontset,
    [switch]$Publish,
    [switch]$Strict
)

$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $false
$xelatex = (Get-Command xelatex -CommandType Application -ErrorAction Stop).Source
$courses = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'courses.json') -Raw -Encoding utf8 |
    ConvertFrom-Json -AsHashtable

if ($Course -and $Course -cnotin $courses.Keys) {
    throw "未知课程：$Course。可选课程：$($courses.Keys -join ', ')"
}
if ($Fontset -and $Fontset -cnotmatch '^[a-zA-Z0-9_-]+$') {
    throw "无效的字体集名称：$Fontset"
}

$selected = if ($Course) { @($Course) } else { @($courses.Keys | Sort-Object) }
$buildRoot = Join-Path $PSScriptRoot 'build'
$scratchRoot = Join-Path $buildRoot ([guid]::NewGuid().ToString('N'))
$builds = foreach ($id in $selected) {
    $pdf = $courses[$id]
    if ($id -cnotmatch '^[a-z0-9]+(?:-[a-z0-9]+)*/[a-z0-9]+(?:-[a-z0-9]+)*$' -or
        $pdf -cnotmatch '^[^\\/:*?"<>|\x00-\x1F]+\.pdf$') {
        throw "课程路径或 PDF 文件名无效：$id"
    }
    $source = Join-Path $PSScriptRoot $id 'src'
    if (-not (Test-Path -LiteralPath (Join-Path $source 'main.tex') -PathType Leaf)) {
        throw "找不到课程入口：$source/main.tex"
    }
    [pscustomobject]@{
        Id = $id
        Source = $source
        Scratch = Join-Path $scratchRoot $id
        Preview = Join-Path $buildRoot $id $pdf
        Published = Join-Path $PSScriptRoot $id $pdf
    }
}

$warningPatterns = @(
    @{ Name = 'Missing character'; Pattern = 'Missing character:' }
    @{ Name = 'Overfull \hbox'; Pattern = 'Overfull \\hbox' }
    @{ Name = 'LaTeX Font Warning'; Pattern = 'LaTeX Font Warning:' }
    @{ Name = 'Undefined reference'; Pattern = 'LaTeX Warning: Reference .* undefined' }
    @{ Name = 'Rerun needed'; Pattern = 'LaTeX Warning: Label\(s\) may have changed' }
)

$texInput = if ($Fontset) { "\def\notesfontset{$Fontset}\input{main.tex}" } else { 'main.tex' }
$strictFailures = [System.Collections.Generic.List[string]]::new()

try {
    foreach ($build in $builds) {
        New-Item -ItemType Directory -Path $build.Scratch -Force | Out-Null
        Push-Location -LiteralPath $build.Source
        try {
            foreach ($pass in 1..2) {
                Write-Host "编译 $($build.Id)（$pass/2）"
                $stdoutLog = Join-Path $build.Scratch "pass-$pass.out"
                & $xelatex -interaction=nonstopmode -halt-on-error -file-line-error -jobname=main "-output-directory=$($build.Scratch)" $texInput *> $stdoutLog
                if ($LASTEXITCODE -ne 0) {
                    Get-Content -LiteralPath $stdoutLog -Tail 40 | Write-Host
                    throw "$($build.Id) 第 $pass 遍编译失败"
                }
            }
            if (-not (Test-Path -LiteralPath (Join-Path $build.Scratch 'main.pdf') -PathType Leaf)) {
                throw "$($build.Id) 未生成 PDF"
            }

            $mainLog = Join-Path $build.Scratch 'main.log'
            if (Test-Path -LiteralPath $mainLog -PathType Leaf) {
                foreach ($check in $warningPatterns) {
                    $hits = @(Select-String -LiteralPath $mainLog -Pattern $check.Pattern)
                    if ($hits.Count -gt 0) {
                        $msg = "$($build.Id): $($check.Name) ($($hits.Count))"
                        Write-Warning $msg
                        if ($Strict) {
                            $strictFailures.Add($msg)
                            $hits | Select-Object -First 5 | ForEach-Object {
                                Write-Host "  L$($_.LineNumber): $($_.Line.Trim())"
                            }
                        }
                    }
                }
            }
        } finally {
            Pop-Location
        }
    }

    if ($Strict -and $strictFailures.Count -gt 0) {
        throw "严格模式检查未通过：$($strictFailures -join '; ')"
    }

    # 全部选定课程编译成功后再更新预览和发布文件。
    foreach ($build in $builds) {
        $compiled = Join-Path $build.Scratch 'main.pdf'
        New-Item -ItemType Directory -Path (Split-Path -Path $build.Preview) -Force | Out-Null
        if ($Publish) {
            $staged = Join-Path $build.Scratch 'publish.pdf'
            [IO.File]::Copy($compiled, $staged)
            [IO.File]::Move($staged, $build.Published, $true)
            Write-Host "更新 $($build.Published)"
        }
        [IO.File]::Move($compiled, $build.Preview, $true)
        Write-Host "预览 $($build.Preview)"
    }
} finally {
    if (Test-Path -LiteralPath $scratchRoot -PathType Container) {
        $resolved = (Resolve-Path -LiteralPath $scratchRoot).ProviderPath
        if ($resolved -eq $scratchRoot -and (Split-Path -Path $resolved) -eq $buildRoot) {
            Remove-Item -LiteralPath $resolved -Recurse -Force
        }
    }
}
