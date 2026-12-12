<div align="center">

# 🎯 deals-hunter-radar

**全网通用「薅羊毛 / 找优惠 / 防踩坑」AI Agent 技能包**

[![License: MIT](https://img.shields.io/badge/License-MIT-2E6F56.svg)](LICENSE)
[![Agent Skill](https://img.shields.io/badge/Standard-SKILL.md-D4622A.svg)](SKILL.md)
[![Platforms](https://img.shields.io/badge/支持平台-Antigravity_%7C_Claude_Code_%7C_Cursor_%7C_Codex-2B629B.svg)](#快速安装)

**[English](README.md) · [简体中文](README.zh-CN.md) · [在线交互 Demo（暖调便当盒）↗](https://cura-h.github.io/deals-hunter-radar/)**

<br/>

<img src="assets/demo-steam-epic.jpg" alt="deals-hunter-radar 暖调便当盒实机效果图" width="760" />

<sub><i>一句话 Prompt 30 秒直出的真实效果：暖调便当盒卡片、S/A/B/C 值不值得抢评级、精准倒计时、隐藏坑点警示 + Steam / SteamDB / Epic 一键直达。</i><br/>
<a href="https://cura-h.github.io/deals-hunter-radar/examples/steam-epic-2026.html">🎮 点开体验完整交互样例：Steam 冬促 &amp; Epic 喜加一 ↗</a> · <a href="https://cura-h.github.io/deals-hunter-radar/examples/ai-deals-2026.html">🤖 点开体验完整交互样例：AI 优惠与停服雷达 ↗</a></sub>

</div>

---

## 为什么做这个 Skill？

平时问 AI「有什么优惠/打折值得买」，拿到的往往是过时的价格、没有截止时间、更不会提醒你隐藏陷阱的泛泛清单。

**`deals-hunter-radar`** 把专业比价与防踩坑流程固化为标准化 `SKILL.md`，适用于**游戏大促（Steam 史低/新史低、Epic 喜加一、Humble/Switch/PS+）、AI 算力与 SaaS 订阅、云服务、数码消费**等任意品类：

- **精准倒计时**：锚定当天本地日期，标清活动开始日、截止日与精确剩余天数。
- **S / A / B / C 量化评级**：一眼区分「🔥 闭眼冲（0 元白嫖 / 新史低）」、「⭐ 按需抢（真便宜但有门槛）」与「❌ 避坑别买」。
- **隐藏坑点审计**：专门排查自然月清零不结转、DLC 刺客、锁区/限指定工具、自动续费原价扣款，并附「涨价 / 停服 / 绝版下架」紧急红榜。
- **3 套按人群抄作业组合**：零成本白嫖党 / 极致性价比党 / 重度刚需党直接对号入座。
- **高颜值暖调便当盒交互网页**：在 Antigravity 中直接在右侧边栏渲染可视化 Preview，在 Cursor / Claude Code 中输出独立单文件 HTML，全关键词可点击直达。

---

## 快速安装

### 方式 1：`skills.sh` 通用一键安装（推荐）

```bash
npx skills add cura-h/deals-hunter-radar -g
```

### 方式 2：Claude Code 插件市场

```bash
claude plugin marketplace add cura-h/deals-hunter-radar
claude plugin install deals-hunter-radar@deals-hunter-radar
```

### 方式 3：全平台一键脚本（自动探测 Antigravity / Claude Code / Cursor / Codex）

**Windows（PowerShell）：**
```powershell
irm https://raw.githubusercontent.com/cura-h/deals-hunter-radar/main/install.ps1 | iex
```

**macOS / Linux / WSL：**
```bash
curl -fsSL https://raw.githubusercontent.com/cura-h/deals-hunter-radar/main/install.sh | bash
```

---

## 对话示例（安装后直接自然提问即可触发）

- *“帮我查一下本周 Epic 免费送什么游戏，顺便看看 Steam 冬季大促 50 元以内的高口碑独立游戏值不值得冲”*
- *“帮我盘点本月海内外 AI API 免费额度、Coding Plan 优惠和即将停服涨价的模型，告诉我哪些值得抢、哪些有坑”*
- *“帮我比价这几款软件的黑五/双十二订阅，生成一份暖调便当盒可视化报告”*

---

## 开源协议

[MIT](LICENSE)
