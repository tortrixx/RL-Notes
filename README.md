# RL-Notes

《强化学习的数学原理》课程笔记，使用 [Typst](https://typst.com) 和仓库内的 [笔记模板](template.typ) 排版。

**📥 [下载最新 PDF](https://github.com/tortrixx/RL-Notes/releases/latest/download/RL-Notes.pdf) · 📖 [在线阅读](https://tortrixx.github.io/RL-Notes/RL-Notes.pdf)**

> 每次推送 `main`，GitHub Actions 自动编译并更新以上链接（release 链接与 GitHub Pages 同步发布）。

## 编译

```bash
typst compile --font-path fonts main.typ RL-Notes.pdf
```

正式 PDF 在 GitHub Actions 的 `macos-15` 上编译。封面、正文和公式中的中文使用系统宋体（Songti SC），英文使用 IBM Plex Serif，数学公式使用 New Computer Modern Math。可用 `typst fonts | grep -Fx "Songti SC"` 检查本机字体。宋体文件不随仓库分发。

没有宋体时，可用仓库内的 Noto Serif SC 预览，换行和分页可能不同。

```bash
typst compile --font-path fonts --ignore-system-fonts --input "cjk=Noto Serif SC" main.typ RL-Notes.pdf
```

PR 自动生成 PDF 预览。也可以在 Actions 中手动运行 **Build PDF** 并选择非 main 分支，可下载该次构建的 PDF 预览，正式 Release 仅由 main 更新。

## 结构

| 路径 | 说明 |
|---|---|
| `main.typ` | 书名、作者、学期、章节顺序和参考文献 |
| `template.typ` | 封面、目录、正文、公式、代码和定理样式 |
| `tests/template.typ` | 模板编译样例，覆盖代码、定理、脚注和引用 |
| `chapters/` | 章节内容（按序号命名） |
| `refs.bib` | 参考文献 |
| `assets/` | 图片 |
| `fonts/` | 构建用字体（OFL / Arphic 许可，含 IBM Plex、Noto Serif SC、AR PL UKai） |

## 写作

在 `chapters/` 新建章节，在 `main.typ` 的参考文献之前用 `#pagebreak()` 和 `#include` 引入。章节按需导入定理环境，编号随章、节自动更新。

```typst
#import "../template.typ": definition

= Basic Concepts
== Policy

#definition[策略][策略 $pi(a | s)$ 描述给定状态下的动作分布。] <policy>

见 @policy。
```

模板由 [ori 0.2.5](https://github.com/OrangeX4/typst-ori) 改编，保留其 [MIT 许可](LICENSE-ori)。编译时直接依赖 [Theorion 0.6.0](https://github.com/OrangeX4/typst-theorion)，首次编译需要下载 Typst 包。CI 使用 Typst 0.15.1。

## 引用

- 正文：`@key`（对应 `refs.bib` 条目）
- 图片：`#ref(<label>)` 交叉引用；图注标注图源

## 许可证

作者原创内容（笔记正文、自绘图表）采用 [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/)（署名-非商业性使用）授权；课程、书籍来源的图片版权归原作者，图注已标注出处。`fonts/` 内字体依各自许可分发（IBM Plex、Noto Serif SC 为 SIL OFL，AR PL UKai 为 Arphic Public License），不随本文档的 CC BY-NC 授权。

## 参考

- [《强化学习的数学原理》](https://github.com/MathFoundationRL/Book-Mathematical-Foundation-of-Reinforcement-Learning)

- [李宏毅 Deep Reinforcement Learning, 2018](https://youtube.com/playlist?list=PLJV_el3uVTsODxQFgzMzPLa16h6B8kWM_&si=kBkxp0OGjZY06Xmt)

- [CleanRL: High-quality Single-file Implementations of Deep RL Algorithms](https://github.com/vwxyzjn/cleanrl)
