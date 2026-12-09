# Course Review Vault (AI + Obsidian 课程复习模板库)

这是一个面向大学专业课学习与考前突击的 **双层 Obsidian 知识库模板**，配合 `AGENTS.md` 中的写作规范与 diff 迭代工作流，可快速复用到任意理工科或专业课程。

## 核心特点

- **完全免费**：仅使用 Obsidian 免费本体、免费社区主题（Tokyo Night）与免费社区插件（Quiet Outline），配合 Git / GitHub 私有仓库实现 0 成本多端同步与版本回溯。
- **双层分层结构**：主线 **专题导览文档** 串联全局，细节下沉到 **知识卡片**（`[[双链]]` 点击即看、返回即回主线），考前搭配 **例题与真题库** 分类巩固。
- **去 AI 味写作规范**：内置于 [`AGENTS.md`](./AGENTS.md)，强调 Technical Blog 脉络、问题驱动、推导优先、追问机制与边界检验，禁用破折号与夸张修饰，英文术语不附括号翻译。
- **越写越顺手的 Diff 闭环**：手动精修每个课程的第一篇导览，让 AI 通过 `git diff` 提炼个人写法追加进 `AGENTS.md`，之后只需轻负担把关主线导览文档。

## 快速开始

1. 打开 Obsidian，选择 **「打开本地仓库 (Open folder as vault)」**，选中本文件夹。
2. 在 Obsidian 中打开 `00-Vault使用与配置指南.md`，按步骤花 1 分钟免费安装 **Tokyo Night** 主题和 **Quiet Outline** 插件。
3. 新建一门课程的复习目录：
   ```powershell
   .\scripts\new-course.ps1 -CourseName "Linear-Algebra" -CourseTitle "线性代数" -Prerequisites "高中数学"
   ```
4. 将课件、手写 PDF、前辈笔记或课堂转录稿放入 `Courses/<课程名>/00-Raw-Materials/`，在 AI 中引用 `AGENTS.md` 开始生成专题规划与第一篇导览。

## 目录结构

```text
course-review-vault/
├── AGENTS.md                        # AI 写作规范、双层结构约束与四步迭代工作流
├── 00-Vault使用与配置指南.md          # Obsidian 主题/插件配置步骤与常用 AI 指令模板
├── _Templates/                      # Obsidian 一键插入模板（总览/导览/卡片/例题）
├── scripts/
│   └── new-course.ps1               # 一键生成新课程复习目录脚本
└── Courses/
    └── Example-Course-Template/     # 完整示例：展示导览、卡片、例题双链联动与排版效果
```
