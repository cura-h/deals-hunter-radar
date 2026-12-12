---
name: deals-hunter-radar
description: >-
  Universal deals, freebies, and price-drop hunting radar skill. Use whenever the
  user asks to find discounts, freebies ("薅羊毛", "喜加一"), evaluate whether a
  promotion is worth buying, track upcoming sales/deadlines, or check
  deprecations/price hikes across ANY domain—including PC/console gaming (Steam
  sales, SteamDB historical lows, Epic Games Store weekly free games, Humble
  Bundle, XGP/PS+/Switch), AI APIs & SaaS subscriptions, cloud services, or
  consumer electronics. Outputs a structured worth-buying S/A/B/C rating,
  exact countdowns, hidden-pitfall audit, clickable direct links, and a
  Warm Bento interactive HTML report.
---

# Deals Hunter Radar

A universal, domain-agnostic deals, freebies, and price-drop hunting framework for AI coding & desktop agents (**Google Antigravity**, **Claude Code**, **Cursor**, **Codex**, and any `SKILL.md`-compatible harness).

Turn any vague question like *"Is this Steam sale worth buying?"* or *"Any good AI API deals this month?"* into a **decision-ready, pitfall-audited, clickable Warm Bento interactive dashboard**.

## Supported Domains
- **Gaming & Freebies**: Steam seasonal sales (historical low vs. new low verification, review score, DLC traps), Epic Games Store weekly/holiday mystery free games, GOG / Prime Gaming, Humble Bundle / Fanatical, Switch / PS+ / XGP, and delisting warnings.
- **AI APIs, Cloud & SaaS**: Free token tiers, new-user credits, off-peak pricing, coding plans, Black Friday / Double-12 promos, model deprecations, and upcoming price hikes.
- **Electronics & General Shopping**: Real checkout price after coupons, historical price comparison, and warranty/return caveats.

---

## 6-Step Execution Workflow

### Step 1: Lock Domain, Baseline Date & Constraints
- Anchor all countdown calculations to the **current local date (`YYYY-MM-DD`)**.
- If the user sets a budget or filter (e.g., *"Steam indie games under $10"*), strictly filter to match; otherwise cover **zero-cost freebies + high-value historical lows + urgent deadlines**.

### Step 2: Live Multi-Source Verification (Zero Hallucinated Prices)
Always verify live pricing, exact dates, and fine print via web search:
- **Gaming**: Official store pages (Steam / Epic / GOG), historical low benchmarks (SteamDB / IsThereAnyDeal), review ratings, bundled DLC status, and exact end timestamps.
- **AI / SaaS / Cloud**: Official pricing pages and terms—specifically audit **hidden traps** (monthly credit expiration / non-rollover, tool or region restrictions, auto-renewal at full price, strict rate limits).

Every included item **must contain 5 fields** (explicitly mark *"verify on store page"* if unavailable—never fabricate):
1. **Timeline**: Start date -> End date -> **Exact remaining days/hours**.
2. **Real Math**: List price vs. sale price, discount %, and comparison to historical low.
3. **Hidden Pitfalls**: Non-rollover limits, region/tool locks, DLC traps, or auto-renewal caveats.
4. **Clear Verdict**: One sentence answering *"Should I grab this right now?"*
5. **Direct Link**: Verified `https://` official store, claim, or changelog URL.

### Step 3: Apply the S / A / B / C Worth-Buying Rating
- **S-Tier (Must Grab)**: Zero-cost freebies worth claiming (e.g., high-rated Epic freebies, long-validity free credits), or a **new historical low** on a top-rated item with no strings attached.
- **A-Tier (Buy If Needed)**: Genuine steep discount (historical low / 50%+ off), but comes with constraints (short expiry, non-rollover monthly plan, specific tool lock-in, or niche audience).
- **B-Tier (Wait / Watch)**: Mediocre discount (above historical low), previously bundled cheaper, or a major seasonal sale is only 1–3 weeks away.
- **C-Tier (Skip / Trap)**: Fake discount (price inflated before sale), shady third-party keys/coupons, imminent shutdown, or base-game bait with overpriced mandatory DLCs.

### Step 4: Add an Urgent "Price Hike / Delisting / Deprecation" Watchlist
Highlight items about to **double in price, lose free tiers, shut down, or get delisted**—sorted by urgency.

### Step 5: Provide 3 Ready-to-Copy Combos by User Profile
Always give 3 actionable combos so users avoid impulse buying:
1. **Zero-Cost Hunter ($0 / ¥0)**
2. **Maximum Value / Budget Pick**
3. **Heavy / Power User Pick**

### Step 6: Deliver an Interactive Warm Bento HTML Report
- Generate a self-contained **Warm Bento** interactive HTML page:
  - Warm cream canvas (`#F6F1E7`), espresso ink (`#2C241E`), rounded Bento cards (Sage `#E6F0EA` for S-Tier, Butter `#FBF4DE` for A-Tier, Apricot `#FCECE3` for urgent watchlist);
  - Sticky top filter bar (`All` / `S-Tier` / `A-Tier` / `Urgent Watchlist` / `Combos`);
  - Every keyword and button uses verified `https://` links with `target="_blank" rel="noopener noreferrer"`.
- **Platform-aware output**:
  - In **Google Antigravity**: Write the HTML as a standalone **HTML Artifact** (`UserFacing: true, RequestFeedback: false`) so it renders directly in the right side pane, and optionally save `.md` + `.html` to the user's designated folder.
  - In **Claude Code / Cursor / CLI agents**: Save the `.md` + `.html` files in the current project's output folder (e.g., `./deals-radar/YYYY-MM-DD.html`) and print a crisp Markdown summary with clickable links in chat.

---

## Pre-Delivery Quality Checklist
- [ ] All countdowns match today's exact local date.
- [ ] Every deal has an S/A/B/C rating + honest hidden-pitfall audit.
- [ ] Zero empty (`#`) or fabricated URLs.
- [ ] Interactive Warm Bento HTML report renders cleanly on both desktop and mobile viewports.
