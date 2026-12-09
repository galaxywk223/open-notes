# 贡献指南

感谢你关注 **Open Notes**！无论是指出一处公式笔误、补充证明细节、优化 TikZ 示意图，还是提出新课程建议，都非常欢迎通过 Issue 或 Pull Request 参与改进。

## 一、提交勘误或建议

- **勘误报告**：请使用 [勘误模板](.github/ISSUE_TEMPLATE/errata.yml)，注明课程名称、章节或页码、定理/例题编号、原文摘录以及修改建议。
- **内容或排版建议**：请使用 [建议模板](.github/ISSUE_TEMPLATE/suggestion.yml)，说明需求背景与预期改进效果。

## 二、提交 Pull Request

1. Fork 本仓库并从 `main` 创建功能分支（如 `fix/linear-algebra-ch03-typo`）。
2. 在对应课程的 `src/chapters/`、`src/frontmatter/` 或 `src/appendix.tex` 中修改源码。
3. 在本地运行构建脚本验证源码能够两遍编译通过且无新增告警：
   - **Windows (PowerShell 7)**：
     ```powershell
     pwsh ./build.ps1 -Course math/<course-name> -Strict
     ```
   - **macOS / Linux**：
     ```bash
     make COURSE=math/<course-name>
     # 若本机无 Windows 字体，可显式指定字体集：
     make COURSE=math/<course-name> FONTSET=fandol
     ```
4. **关于提交 PDF**：
   - 仓库中的正式 PDF 统一在 Windows 字体环境（`fontset=windows`）下编译并经逐页人工视觉核对后发布。
   - **PR 中建议仅提交 `.tex` / 文档源码改动**，不要用不同字体环境编译出的 PDF 覆盖成品文件；合并前维护者会统一重新编译、视觉验收并更新 PDF。
5. 提交信息建议遵循 [Conventional Commits](https://www.conventionalcommits.org/)（如 `fix(linear-algebra): 修正定理 3.2 矩阵维数笔误`、`docs: 补充 Linux 编译说明`）。

## 三、讲义编写与排版约定

为保证整套丛书风格统一，修改或撰写讲义正文时请遵循以下约定：

### 1. 语言与文风
- **独立成书的学术书面语**：客观陈述，以数学对象、定理或方法作主语。
- **避免口语化与旁白腔**：正文、证明与注记中不使用第一/二人称（「我们」「你」「大家」）、中文感叹号 `！` 或口语化夸饰词。
- **去元叙事**：正文中不写「某教材」「某视频」「考试必考」等来源或应试元标签；参考教材或灵感来源统一记录在课程 `README.md` 中。
- **推导零跳步**：关键定理证明与例题解答统一写入 `proofbox` / `solbox` 环境，过程完整严谨，以 `\qedmark` 收尾。

### 2. 符号与环境规范
- 首次引入核心概念使用 `\term{中文术语}{English term}`，次要术语使用 `\termzh{中文术语}`。
- 不等号默认已映射为国内教材习惯的 `\geqslant` / `\leqslant`；微分算子使用正体 `\mathrm{d}`（或课程内定义的 `\dd`）。
- 正文统一使用共用模板 `tex/environments.tex` 提供的按章编号环境：`definition`、`theorem`、`proposition`、`corollary`、`property`、`algorithm`、`example` 及无编号 `remark`。
- 列表层级控制在两层以内，使用 `items`、`subitems`、`psteps`。
- 正文 TikZ 配图保持黑白素雅风格（浅灰网格、黑色线条与浅灰斜线阴影），不在正文图中引入额外彩色。

### 3. 仓库结构与新增课程
- 仓库仅收录自编讲义源码、成品 PDF 与配套共用排版模板，**不收录**第三方教材、课件、试题或受版权保护的原始资料。
- 新增课程目录置于 `<学科>/<kebab-case-course>/`，至少包含：
  - `README.md`（课程简介、章节大纲与参考说明）
  - `src/main.tex`、`src/style.tex`、`src/notation.tex`（按需）、`src/frontmatter/{cover-art,overview}.tex`、`src/chapters/*.tex`、`src/appendix.tex`
  - 在根目录 `courses.json` 中登记课程路径与成品 PDF 文件名，并更新根 `README.md` 目录表。

## 四、许可说明

向本仓库提交贡献即表示你同意：
- 讲义内容、图示与文档改动按 [CC BY-NC-SA 4.0](LICENSE) 发布；
- `tex/` 共用模板与构建/CI 脚本改动按 [MIT License](LICENSE-CODE) 发布。
