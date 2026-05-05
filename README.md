# Takagi Neko

一个可直接使用的自定义 Codex Pet。

`Takagi Neko` 以高木同学为灵感，做成了猫咪装风格的像素感桌宠动画，仓库里同时保留了最终可安装文件和完整生成过程。

![Takagi Neko Spritesheet](final/spritesheet.webp)

## 快速开始

如果你只是想把它装进自己的 Codex，直接用 `package/takagi-neko` 就可以。

### 1. 复制到本地 Codex pets 目录

Windows:

```powershell
New-Item -ItemType Directory -Force "$env:USERPROFILE\.codex\pets" | Out-Null
Copy-Item -Recurse -Force .\package\takagi-neko "$env:USERPROFILE\.codex\pets\takagi-neko"
```

安装后目录应当是：

```text
%USERPROFILE%\.codex\pets\takagi-neko
├─ pet.json
└─ spritesheet.webp
```

### 2. 确认 `pet.json`

仓库里已经带好了可直接使用的配置文件：

```json
{
  "id": "takagi-neko",
  "displayName": "Takagi Neko",
  "description": "A Takagi-san inspired Codex pet with playful cat costume energy and faithful character identity.",
  "spritesheetPath": "spritesheet.webp"
}
```

### 3. 在 Codex 中启用或刷新 pets

把目录复制进去后，重新打开 Codex 或刷新自定义 pets 列表即可看到 `Takagi Neko`。

## 仓库里什么能直接用

如果你是从 GitHub 进来的，最重要的文件是这两个：

- `package/takagi-neko/pet.json`
- `package/takagi-neko/spritesheet.webp`

如果你只想安装，不需要关心其它生成中间文件。

## 项目概览

- Pet ID: `takagi-neko`
- Display Name: `Takagi Neko`
- Atlas 规格: `8` 列 x `9` 行
- 单帧尺寸: `192 x 208`
- 最终尺寸: `1536 x 1872`
- 色键背景: `#00FFFF`
- 主生成方式: `$imagegen`

## 动画内容

| 状态 | 行号 | 帧数 | 说明 |
| --- | ---: | ---: | --- |
| `idle` | 0 | 6 | 待机呼吸/眨眼 |
| `running-right` | 1 | 8 | 向右奔跑 |
| `running-left` | 2 | 8 | 向左奔跑 |
| `waving` | 3 | 4 | 挥手 |
| `jumping` | 4 | 5 | 起跳/腾空/落下 |
| `failed` | 5 | 8 | 失败/沮丧反应 |
| `waiting` | 6 | 6 | 等待动作 |
| `running` | 7 | 6 | 原地奔跑 |
| `review` | 8 | 6 | 审阅/观察动作 |

## 质量状态

当前仓库里的最终结果已经通过校验：

- `final/validation.json` 中 `ok = true`
- `qa/review.json` 中 `errors = []`
- `qa/run-summary.json` 中 `ok = true`

## 预览

### Contact Sheet

![Takagi Neko Contact Sheet](qa/contact-sheet.png)

## 仓库结构

```text
takagi-neko-run/
├─ package/                 可直接安装到 Codex 的成品目录
├─ final/                   最终 spritesheet 与 validation 结果
├─ qa/                      Contact sheet 与 QA 结果
├─ decoded/                 每个状态对应的整条生成 strip
├─ frames/                  拆出的单帧 PNG
├─ prompts/                 base 与各动画行提示词
├─ references/              参考图与布局辅助图
├─ pet_request.json         本次 pet 规格定义
├─ imagegen-jobs.json       生成任务清单与来源追踪
└─ resume_pending_rows.ps1  补跑未完成行的辅助脚本
```

## 如果你想自己继续改

这个仓库不只是成品，也保留了完整的可迭代工作流。常见改法是：

1. 修改 `prompts/rows/<state>.md`
2. 重新生成对应状态的 strip
3. 更新 `decoded/<state>.png`
4. 重新拆帧、finalize 和 QA

如果只是补跑缺失状态，可以参考：

```powershell
./resume_pending_rows.ps1
```

这个脚本当前预设补跑：

- `waiting`
- `running`
- `review`

它依赖本机可用的 `python`、`OPENAI_API_KEY` 和 `hatch-pet` skill。

## 适合拿它做什么

- 直接安装成一个自定义 Codex Pet
- 当作自定义 pet 项目的参考模板
- 在现有基础上继续修图、补帧和重跑 QA
