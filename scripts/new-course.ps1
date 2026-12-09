param(
    [Parameter(Mandatory = $true)]
    [string]$CourseName,

    [Parameter(Mandatory = $false)]
    [string]$CourseTitle = "",

    [Parameter(Mandatory = $false)]
    [string]$Prerequisites = "请填写先修课程",

    [Parameter(Mandatory = $false)]
    [ValidateSet("full-kb", "sprint")]
    [string]$Mode = "full-kb"
)

$ErrorActionPreference = "Stop"

$VaultRoot = Split-Path -Parent $PSScriptRoot
$CourseDir = Join-Path (Join-Path $VaultRoot "Courses") $CourseName

if ([string]::IsNullOrWhiteSpace($CourseTitle)) {
    $CourseTitle = $CourseName
}

if (Test-Path $CourseDir) {
    Write-Error "Course directory already exists: $CourseDir"
    exit 1
}

$SubDirs = @(
    "00-Raw-Materials",
    "01-Guides",
    "02-Cards",
    "03-Exam-Bank",
    "99-Assets"
)

foreach ($dir in $SubDirs) {
    New-Item -ItemType Directory -Path (Join-Path $CourseDir $dir) -Force | Out-Null
}

# Create placeholder in 99-Assets
New-Item -ItemType File -Path (Join-Path $CourseDir "99-Assets\.gitkeep") -Force | Out-Null

# Create Raw Materials README
$RawReadme = @"
# 00-Raw-Materials 原始资料存放区（$CourseTitle）

将本课程的原始学习资料放入此目录，供 AI 提取专题框架与推导细节：

- 课程课件（PDF / PPTX / 导出的 Markdown）
- 老师手写讲义与板书扫描件
- 课堂录像转录文本（例如智云课堂转录脚本输出的 txt / md）
- 前辈笔记、作业题与历年真题试卷
"@
[System.IO.File]::WriteAllText((Join-Path $CourseDir "00-Raw-Materials\README.md"), $RawReadme, [System.Text.UTF8Encoding]::new($false))

# Create Course MOC from template
$MocContent = @"
---
type: moc
course: "$CourseName"
prerequisites: "$Prerequisites"
mode: $Mode
tags:
  - course-index
status: planning
---

# $CourseTitle：课程总览与复习路线

## 1. 课程定位与受众设置
- **受众背景**：面向已修完 $Prerequisites 的本科生。
- **核心主线**：（放入原始资料后，可让 AI 通读 `00-Raw-Materials/` 自动提炼）。
- **原始资料来源**（存放于 `00-Raw-Materials/`）：
  - 课程 Slides / 教材：
  - 课堂转录稿 / 手写笔记：
  - 作业与历年真题：

## 2. 符号与术语约定

| 符号 | 含义 | 维度 / 备注 |
| :--- | :--- | :--- |
|  |  |  |

## 3. 专题主线目录（第一层：Guides）

> 审查策略：每完成一个专题，重点亲自精修对应的 **导览文档**；知识卡片按需点阅。

| 序号 | 专题导览 | 核心问题与方法演进 | 对应课件 | 状态 |
| :---: | :--- | :--- | :--- | :---: |
| 01 | `[[专题01-待规划]]` | （等待 AI 读取原始资料后填充） | - | `todo` |

## 4. 应试题型与历年真题索引（`03-Exam-Bank/`）

| 题型分类 | 关联考点卡片 | 高频程度 | 状态 |
| :--- | :--- | :---: | :---: |
|  |  |  |  |

## 5. 考前冲刺检查清单
- [ ] 合上笔记能够完整复述所有专题之间的演化逻辑。
- [ ] 所有导览文档中的边界退化情形均已理解。
- [ ] `03-Exam-Bank/` 中的高频真题已独立推导完成。
"@
[System.IO.File]::WriteAllText((Join-Path $CourseDir "00-课程总览.md"), $MocContent, [System.Text.UTF8Encoding]::new($false))

Write-Host "Created course workspace: $CourseDir" -ForegroundColor Green
Write-Host "Next steps:"
Write-Host "  1. Put slides / PDFs / transcripts into: Courses\$CourseName\00-Raw-Materials\"
Write-Host "  2. Ask AI to read AGENTS.md and propose the syllabus in Courses\$CourseName\00-课程总览.md"
