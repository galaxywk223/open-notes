# Open Notes

> 自编 LaTeX 课程讲义合集 — 统一出版级排版、完整零跳步证明、原创 TikZ 矢量配图，提供可直接阅读的 PDF 与完整可编译源码。

[![CI](https://github.com/galaxywk223/open-notes/actions/workflows/ci.yml/badge.svg)](https://github.com/galaxywk223/open-notes/actions/workflows/ci.yml)
[![Content License: CC BY-NC-SA 4.0](https://img.shields.io/badge/Content-CC%20BY--NC--SA%204.0-lightgrey.svg)](LICENSE)
[![Code License: MIT](https://img.shields.io/badge/Templates%20%26%20Scripts-MIT-blue.svg)](LICENSE-CODE)
[![Engine: XeLaTeX](https://img.shields.io/badge/Engine-XeLaTeX-008080.svg)](#本地编译)

[课程目录](#课程目录) · [体例与特点](#体例与特点) · [本地编译](#本地编译) · [勘误与贡献](CONTRIBUTING.md) · [English Overview](#english-overview)

---

## 封面一览

<table>
  <tr>
    <td align="center" width="25%">
      <a href="math/linear-algebra/">
        <img src="assets/previews/linear-algebra.png" alt="线性代数讲义封面" width="190" />
      </a><br />
      <a href="math/linear-algebra/"><strong>线性代数</strong></a>
    </td>
    <td align="center" width="25%">
      <a href="math/probability/">
        <img src="assets/previews/probability.png" alt="概率论与数理统计讲义封面" width="190" />
      </a><br />
      <a href="math/probability/"><strong>概率论与数理统计</strong></a>
    </td>
    <td align="center" width="25%">
      <a href="math/abstract-algebra/">
        <img src="assets/previews/abstract-algebra.png" alt="近世代数讲义封面" width="190" />
      </a><br />
      <a href="math/abstract-algebra/"><strong>近世代数</strong></a>
    </td>
    <td align="center" width="25%">
      <a href="math/real-analysis/">
        <img src="assets/previews/real-analysis.png" alt="实变函数讲义封面" width="190" />
      </a><br />
      <a href="math/real-analysis/"><strong>实变函数</strong></a>
    </td>
  </tr>
</table>

---

## 课程目录

目前收录 4 门本科数学课程讲义，内容将持续维护并逐步扩展至更多学科方向。也可在 [Releases](https://github.com/galaxywk223/open-notes/releases) 页面打包或单独下载各期发布版 PDF。

### 数学（`math/`）

| 课程 | 成品 PDF | 章数 | 页数 | 内容聚焦 | 更新 |
| --- | --- | --- | --- | --- | --- |
| [线性代数](math/linear-algebra/) | [线性代数讲义.pdf](math/linear-algebra/线性代数讲义.pdf) | 8 章 + 附录 | 44 | 线性变换几何主线、四个基本子空间、谱定理与 SVD | 2026-12 |
| [概率论与数理统计](math/probability/) | [概率论与数理统计讲义.pdf](math/probability/概率论与数理统计讲义.pdf) | 10 章 + 附录 | 78 | 概率公理、卷积与中心极限定理、统计推断与贝叶斯方法 | 2026-12 |
| [近世代数](math/abstract-algebra/) | [近世代数讲义.pdf](math/abstract-algebra/近世代数讲义.pdf) | 4 章 + 附录 | 29 | 映射与等价关系、群与同态基本定理、环、理想、整环与域 | 2026-12 |
| [实变函数](math/real-analysis/) | [实变函数讲义.pdf](math/real-analysis/实变函数讲义.pdf) | 5 章 + 附录 | 29 | 集合基数、点集拓扑、Lebesgue 测度、可测函数与积分三大定理 | 2026-12 |

---

## 体例与特点

- **统一丛书装帧**：所有讲义共享根目录 `tex/` 排版模板——每门课配独立主色、本课标志性数学图形封面、独立扉页与目录页、按章自动切换页眉与 PDF 侧栏书签。
- **结构清晰可查**：正文第 1 页附整页 TikZ「全书体系」结构图；全文采用按章自动编号的 `定义 / 定理 / 命题 / 推论 / 性质 / 算法 / 例` 与无编号 `注`；文末附三线表速查附录。
- **严谨零跳步**：关键定理证明与典型例题解答独立收入左侧细竖线跨页证明/解答区，保持独立成书的学术书面语风格，核心术语首次出现标注规范英文原词。
- **分章模块化源码**：每门课的 `src/main.tex` 为总入口，按序加载 `frontmatter/`、`chapters/*.tex` 与 `appendix.tex`，便于按章阅读、复用模板或提交局部勘误 PR。

## 仓库结构

```text
open-notes/
├── math/                       # 数学类课程讲义
│   ├── linear-algebra/         #   每门课含 README.md、成品 PDF 与 src/ 分章源码
│   ├── probability/
│   ├── abstract-algebra/
│   └── real-analysis/
├── tex/                        # 跨课程共用的出版级 LaTeX 排版模板（MIT 许可）
├── assets/previews/            # 封面预览缩略图
├── courses.json                # 课程路径与成品 PDF 映射清单
├── build.ps1                   # Windows / PowerShell 7 构建与严格日志校验脚本
├── Makefile                    # Linux / macOS 构建入口
├── CONTRIBUTING.md             # 勘误与协作指南
├── CHANGELOG.md                # 版本变更记录
├── LICENSE                     # 内容许可（CC BY-NC-SA 4.0）
└── LICENSE-CODE                # 模板与脚本许可（MIT）
```

## 本地编译

讲义基于 `ctexart` 文档类编写，需要 **TeX Live**（或 MiKTeX）与 **XeLaTeX** 引擎。

共用入口 [`tex/base.tex`](tex/base.tex) 默认由 `ctexart` 按当前操作系统自动选择中文字体集（Windows 自动使用系统字体 `windows`，macOS 使用 `mac`，Linux 使用 `fandol`），也支持在命令行通过参数显式覆盖字体集，无需修改源码。

### Windows（PowerShell 7）

在仓库根目录运行 `build.ps1`（自动执行两遍 `xelatex` 并输出预览至 `build/<学科>/<课程>/`）：

```powershell
# 编译全部课程至 build/
pwsh ./build.ps1

# 仅编译单门课程并开启严格日志检查（0 缺字、0 超宽、0 字体告警）
pwsh ./build.ps1 -Course math/abstract-algebra -Strict

# 核对预览无误后更新课程目录下的正式 PDF
pwsh ./build.ps1 -Course math/abstract-algebra -Publish -Strict

# 显式指定字体集（可选）
pwsh ./build.ps1 -Course math/abstract-algebra -Fontset fandol
```

### macOS / Linux

在仓库根目录使用 `Makefile`：

```bash
# 编译全部课程至 build/
make

# 仅编译单门课程
make COURSE=math/abstract-algebra

# 显式指定字体集（例如 Linux 下的 fandol）
make FONTSET=fandol

# 清理构建预览与中间文件
make clean
```

也可直接进入单门课程的 `src/` 目录手动执行两遍 `xelatex`：

```bash
cd math/abstract-algebra/src
xelatex main.tex
xelatex main.tex
```

> 注：仓库内附带的成品 PDF 均在 Windows 字体环境（`fontset=windows`）下精排并逐页人工视觉核对后生成；使用 `fandol` 等其他字体集编译时，跨页位置可能与正式版略有差异。

## 勘误与贡献

发现公式笔误、证明疏漏或排版问题，或有新课程与改进建议，欢迎提交 [Issue](https://github.com/galaxywk223/open-notes/issues/new/choose) 或 Pull Request。协作规范与排版约定请阅读 [CONTRIBUTING.md](CONTRIBUTING.md)。

## 许可协议

本仓库采用**内容与代码分离的双许可**：

- **讲义内容、PDF 与预览图**（`math/`、`assets/` 与各类说明文档）：采用 [CC BY-NC-SA 4.0](LICENSE) 许可——可自由分享与改编，须署名、仅限非商业使用，并以相同方式共享。
- **共用排版模板与构建工具**（`tex/`、`build.ps1`、`Makefile`、`.github/`）：采用 [MIT License](LICENSE-CODE) 许可——欢迎自由复用、修改并用于你自己的 LaTeX 讲义或笔记项目。

---

## English Overview

**Open Notes** is a collection of self-authored undergraduate mathematics lecture notes in Chinese, written in modular XeLaTeX (`ctexart` + TikZ) with a unified publication-grade layout, complete step-by-step proofs, and ready-to-read PDFs.

- **Included Courses**: Linear Algebra (44 pp.), Probability & Statistics (78 pp.), Abstract Algebra (29 pp.), and Real Analysis (29 pp.).
- **Build**: Requires TeX Live / XeLaTeX. Run `pwsh ./build.ps1` on Windows or `make FONTSET=fandol` on Linux/macOS.
- **Dual License**: Lecture notes and PDFs are licensed under **CC BY-NC-SA 4.0** ([LICENSE](LICENSE)); shared LaTeX templates (`tex/`) and build scripts are licensed under **MIT** ([LICENSE-CODE](LICENSE-CODE)).
