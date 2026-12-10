# 课程复习知识库（Obsidian 双层笔记）

本仓库为 **Obsidian 纯笔记版** 课程复习仓库（不含原版课件 PDF，体积极轻），已内置深色模式、英文字体 `Palatino Linotype` + 中文楷体混排与自定义排版 CSS，同学下载后用 Obsidian 打开即可获得完全一致的阅读体验。

## 当前收录课程

- **《制造系统决策与优化》（规划论全范围：第 2、3、5、7、8 章）** → [`Courses/Manufacturing-Decision-Optimization/00-课程总览.md`](./Courses/Manufacturing-Decision-Optimization/00-课程总览.md)
  - **7 篇专题速通导览**（`01-Guides/`）：线性规划、单纯形表与大 M/两阶段法、对偶理论与对偶单纯形法、灵敏度分析与参数规划、线性目标规划、非线性规划与 SUMT、动态规划。
  - **23 张底层推导卡片**（`02-Cards/`）：正文双链一键下钻查看详细公式与证明，`Alt + ←` 返回主线。
  - **课堂例题 + 29/29 全部课后习题精解**（`03-Exam-Bank/`）：打开 `00-全部课后习题清单.md` 可逐题跳转解析并打勾复盘。

## 同学如何打开（3 步开箱即用）

1. 点击本页右上角绿色按钮 **Code → Download ZIP**（或执行 `git clone`），将压缩包**完整解压**到本地文件夹。
2. 安装并打开免费软件 **[Obsidian](https://obsidian.md/)**。
3. 选择 **「打开本地仓库（Open folder as vault）」**，选中解压出来的最外层文件夹，进入 `Courses/Manufacturing-Decision-Optimization/00-课程总览.md` 即可开始复习。

## 仓库目录结构

```text
course-review-vault/
├── .obsidian/                           # 已配置好的外观、字体、排版 CSS 与核心插件设置
├── AGENTS.md                            # AI 写作规范与双层知识库协作流程
├── 00-Vault使用与配置指南.md              # Obsidian 进阶配置指南（Tokyo Night / Quiet Outline）
├── _Templates/                          # Obsidian 笔记模板
├── scripts/new-course.ps1               # 新建其他课程目录脚本
└── Courses/
    ├── Manufacturing-Decision-Optimization/   # 《制造系统决策与优化》规划论完整复习库
    │   ├── 00-课程总览.md
    │   ├── 01-Guides/                   # 7 篇速通导览
    │   ├── 02-Cards/                    # 23 张底层推导卡片
    │   └── 03-Exam-Bank/                # 7 篇课堂例题 + 5 篇课后作业精解 + 29 题总清单
    └── Example-Course-Template/         # 模板示例课程
```
