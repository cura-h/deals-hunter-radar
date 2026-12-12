<div align="center">

# 🎯 deals-hunter-radar

**Universal Deals, Freebies & Price-Drop Hunting Skill for AI Agents**

[![License: MIT](https://img.shields.io/badge/License-MIT-2E6F56.svg)](LICENSE)
[![Agent Skill](https://img.shields.io/badge/Standard-SKILL.md-D4622A.svg)](SKILL.md)
[![Platforms](https://img.shields.io/badge/Works_With-Antigravity_%7C_Claude_Code_%7C_Cursor_%7C_Codex-2B629B.svg)](#installation)

**[English](README.md) · [简体中文](README.zh-CN.md) · [Live Interactive Demo ↗](https://cura-h.github.io/deals-hunter-radar/)**

<br/>

<img src="assets/demo-steam-epic.jpg" alt="deals-hunter-radar Warm Bento Live Preview" width="760" />

<sub><i>Real output generated from one prompt — Warm Bento UI, S/A/B/C worth-buying ratings, exact countdowns, pitfall alerts &amp; direct Steam / SteamDB / Epic links.</i><br/>
<a href="https://cura-h.github.io/deals-hunter-radar/examples/steam-epic-2026.html">🎮 Open Full Steam &amp; Epic Interactive Sample ↗</a> · <a href="https://cura-h.github.io/deals-hunter-radar/examples/ai-deals-2026.html">🤖 Open Full AI API Deals &amp; Deprecations Sample ↗</a></sub>

</div>

---

## Why `deals-hunter-radar`?

Most AI answers to *"Is this sale worth buying?"* are generic lists with outdated prices and zero fine-print checks.

**`deals-hunter-radar`** turns your AI agent into a sharp, pitfall-auditing deal analyst across **any domain**—**Steam seasonal sales, Epic Games Store freebies, AI API credits, SaaS subscriptions, cloud promos, or consumer electronics**:

- **Live Multi-Source Verification**: Anchors exact start/end dates & remaining countdowns to today's date.
- **S / A / B / C Worth-Buying Rating**: Separates true zero-cost freebies & new historical lows (`S-Tier`) from constrained deals (`A-Tier`) and fake/bait discounts (`C-Tier`).
- **Hidden-Pitfall Audit**: Flags non-rollover monthly credits, DLC traps, region/tool locks, auto-renewal gotchas, and upcoming price hikes/delistings.
- **3 Ready-to-Copy Combos**: Tailored picks for Zero-Cost Hunters, Budget Maximizers, and Power Users.
- **Warm Bento Interactive HTML Report**: Renders directly in the right side pane (Antigravity) or as a standalone single-file HTML dashboard with filter pills and verified clickable links.

---

## Installation

### Option 1: Universal `skills.sh` CLI (Recommended)

```bash
npx skills add cura-h/deals-hunter-radar -g
```

### Option 2: Claude Code Plugin Marketplace

```bash
claude plugin marketplace add cura-h/deals-hunter-radar
claude plugin install deals-hunter-radar@deals-hunter-radar
```

### Option 3: One-Line Installer (Antigravity / Claude Code / Cursor / Codex)

**Windows (PowerShell):**
```powershell
irm https://raw.githubusercontent.com/cura-h/deals-hunter-radar/main/install.ps1 | iex
```

**macOS / Linux / WSL:**
```bash
curl -fsSL https://raw.githubusercontent.com/cura-h/deals-hunter-radar/main/install.sh | bash
```

---

## Example Prompts

Once installed, simply ask naturally in any new conversation:

- *"Check this week's Epic Games Store free game and find Steam indie games under $10 at historical lows."*
- *"Audit all active AI API free tiers, coding plan promos, and model deprecations this month—tell me which ones are actually worth grabbing."*
- *"Is the current Steam Winter Sale worth buying now or should I wait? Give me a Warm Bento interactive report."*

---

## Rating Framework

| Tier | Meaning | Criteria |
| :---: | :--- | :--- |
| **🔥 S-Tier** | **Must Grab** | Zero-cost high-value freebies (Epic freebies, long-validity credits) or a **new historical low** with no strings attached. |
| **⭐ A-Tier** | **Buy If Needed** | Genuine steep discount (50%+ off / historical low), but has constraints (non-rollover monthly expiry, specific tool lock-in). |
| **⚖️ B-Tier** | **Wait / Watch** | Mediocre discount, previously bundled cheaper, or a major seasonal sale is only 1–3 weeks away. |
| **❌ C-Tier** | **Skip / Trap** | Inflated pre-sale price, shady third-party coupons, imminent sunset, or overpriced mandatory DLC bait. |

---

## Repository Structure

```text
deals-hunter-radar/
├── SKILL.md                           # Standard entry for `npx skills add`
├── skills/deals-hunter-radar/SKILL.md # Plugin-packaged skill path
├── .claude-plugin/
│   ├── plugin.json                    # Claude Code plugin manifest
│   └── marketplace.json               # Marketplace registry descriptor
├── docs/index.html                    # Interactive Warm Bento Live Demo (GitHub Pages)
├── install.ps1                        # Windows multi-agent installer
├── install.sh                         # macOS / Linux multi-agent installer
├── README.md                          # English documentation
├── README.zh-CN.md                    # Simplified Chinese documentation
└── LICENSE                            # MIT License
```

## License

[MIT](LICENSE)
