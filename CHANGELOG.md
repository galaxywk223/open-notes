# Changelog

本文件记录 **Open Notes** 仓库的主要版本变更，格式参考 [Keep a Changelog](https://keepachangelog.com/zh-CN/1.1.0/)。

## [1.0.0] - 2026-12-09

### Added
- 首批公开发布 4 门本科数学课程讲义（完整 LaTeX 分章源码 + 成品 PDF）：
  - **线性代数**（`math/linear-algebra`，8 章 + 附录，44 页，主色 `#5B4A86`）
  - **概率论与数理统计**（`math/probability`，10 章 + 附录，78 页，主色 `#9C6B1E`）
  - **近世代数**（`math/abstract-algebra`，4 章 + 附录，29 页，主色 `#2B3F6C`）
  - **实变函数**（`math/real-analysis`，5 章 + 附录，29 页，主色 `#7A2E3A`）
- 统一的出版级共用 LaTeX 模板体系（`tex/`）：封面/扉页/封底、独立目录、全书体系概览页、按章编号数学环境与跨页证明/解答区。
- 跨平台构建与自动化检查体系：
  - `tex/base.tex` 支持自动检测系统字体集与 `\notesfontset` 参数覆盖。
  - Windows `build.ps1`（支持 `-Course`、`-Fontset`、`-Publish`、`-Strict` 严格日志自检）与 Linux/macOS `Makefile`。
  - GitHub Actions CI（`.github/workflows/ci.yml`）自动校验 `courses.json`、文风与隐私红线及 Linux `fandol` 字体全量编译。
- 完整的开源社区治理文档：双许可（内容 `CC BY-NC-SA 4.0` + 模板与脚本 `MIT`）、`CONTRIBUTING.md`、封面预览图与 Issue/PR 模板。
