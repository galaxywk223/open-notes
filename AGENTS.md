# open-notes 维护说明

- 仓库只收录本人编写的讲义（PDF + LaTeX 源码）及配套共用模板与构建工具。教材、课件、教案、试题、录音等第三方资料一律不收；新增其他类型内容须先经维护者确认。
- 许可分工：讲义内容、PDF 与预览图采用 `CC BY-NC-SA 4.0`（`LICENSE`）；`tex/` 共用模板及构建/CI 脚本采用 `MIT`（`LICENSE-CODE`）。
- 目录按学科分一级（`math/`，后续可扩展 `cs/` 等），课程目录使用英文 `kebab-case`。
- PDF 统一命名为 `<课程名>讲义.pdf`。源码按 `src/main.tex` 中的顺序加载 `frontmatter/`、`chapters/` 和 `appendix.tex`；课程样式与专用记号分别在 `src/style.tex`、`src/notation.tex` 维护，共用版式位于根目录 `tex/`。

## 新增或更新讲义

1. 在对应的分章文件（`src/chapters/*.tex`）或附录中编辑正文；新增课程时同步在 `courses.json` 登记课程路径与成品 PDF 文件名。
2. 运行 `pwsh ./build.ps1 -Course <学科/课程> -Strict`（或在 Linux/macOS 运行 `make COURSE=<学科/课程>`），在 `build/` 下核对预览，确保 0 报错、0 缺字、0 字体告警、0 超宽（Overfull `\hbox`）。省略 `-Course` 时编译全部课程。
3. 对预览使用 `pdfinfo` 核对页数，使用 `pdftotext` 检查姓名、学号、学校、邮箱、电话等个人信息，并对受改动页面用 `pdftoppm` 人工视觉验收；通过后在 Windows 字体环境下加 `-Publish` 更新成品 PDF。
4. 新增课程时按统一格式编写课程 `README.md` 并生成 `assets/previews/<course>.png` 封面预览图；成品页数或日期变化时同步更新根 `README.md` 目录表与 `CHANGELOG.md`。
5. 按 Conventional Commits 提交并推送至 `galaxywk223/open-notes`，确认 GitHub Actions CI 通过。
