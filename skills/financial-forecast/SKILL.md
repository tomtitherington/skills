---
name: financial-forecast
description: Guide someone through building a 12-month financial forecast for their startup, based on their Lean Canvas and Value Proposition Canvas. Produces a single live Excel sheet (`financial-forecast.xlsx`) with a month-by-month P&L organised into stacked blocks — customer growth, usage, revenue, direct costs, gross margin, employment, operating expenses, EBITDA — where each row represents exactly one thing and is either a coloured **assumption** cell or a white **calculated** cell. The person can change any coloured input and the model recalculates. The purpose is to model the **business model** of an idea — the unit economics and operating shape of the business — not cash position or fundraising needs. Use this whenever someone wants to model their startup's financials, pressure-test the economics of an idea, or figure out when the business model becomes profitable. Trigger on phrases like "build a financial model", "create a forecast", "model my financials", "when do I break even", "build a P&L", or "create projections". Do NOT use this for pitch deck narrative, investor Q&A, accounting, runway/cash modelling, or fundraising sizing — this is for building the business-model forecast itself. Do NOT use this before a Lean Canvas exists — the pricing and cost structure blocks are essential inputs.
---

# Financial Forecast

## What this skill does

This skill helps a person build a **12-month financial forecast** for their startup — a month-by-month P&L (profit and loss) model that shows how revenue and costs evolve over the first year. The output is a single **live Excel sheet** (`financial-forecast.xlsx`) representing the person's realistic, achievable plan.

The purpose is to model the **business model itself** — the unit economics, cost shape, and operating profitability of the idea. It is deliberately **not** a cashflow, runway, or fundraising model. There is no opening cash balance, no burn-rate-to-zero calculation, and no implied-runway metric. If the person wants to layer cash, raise sizing, or runway projections on top later, that's a separate exercise — but right now we're asking "does this business model work?", not "how much money do we need to raise?".

The sheet is organised top-to-bottom into stacked blocks (clients → usage → revenue → COGS → gross profit → employment → operating expenses → EBITDA). Inside each block, **assumption rows are coloured** (the person's editable inputs) and **calculation rows are white** (Excel formulas referencing the coloured cells in the same column). Every row represents exactly one thing — *Opening clients*, *Churn rate*, *Price per token*, *CEO annual salary* — named in column A. Change any coloured cell and the model recalculates.

**Only one version is built.** No upside/downside split — the person can flex inputs to explore scenarios themselves.

The model uses two kinds of blocks:

- **Definition block** — defines resources once, as the single source of truth (Employment only). Its total is a memo line (not added directly into EBITDA below). Employment needs this treatment because salaries split across multiple destinations (COGS-maintenance, COGS-support, OpEx) via fractional allocations.
- **Classification blocks** — group resources into the P&L categories that matter for investors and operators (COGS, OpEx). COGS references back to the Employment block via fractional allocations. OpEx contains the non-COGS portion of salaries (referenced from Employment) plus every overhead line directly as its own coloured assumption row — there is no separate Overheads block, because overheads only ever flow into OpEx.

The model structure follows a proven early-stage SaaS-style P&L format, using Stripe's COGS framework:

1. **Customer / user growth** — opening count, additions, losses, churn, closing
2. **Usage metrics** — users per customer, usage per user per month (e.g. sessions, API calls, items processed)
3. **Revenue** — price per unit × volume → total revenue + annualised runrate
4. **Cost of Goods Sold (COGS)** — everything required to deliver the service to each unit of revenue. Sub-categories (one sub-block each, with a subtotal):
   - *Fixed costs of delivery* — always-on platform fees you'd pay even with zero usage (Vercel Pro base, Supabase Pro base, Sentry, base DB plans, any other always-on infra)
   - *Variable costs of delivery* — anything that scales with customers or usage (inference / API spend, storage, bandwidth, serverless compute, payment processing, materials, logistics, per-call fees, PaaS metered overage)
   - *Customer support* — fractional allocation of support-team salaries + support tooling (often nil at early stage)
   - *Development & maintenance* — fractional allocation of developer salaries on ongoing product maintenance / operations (NOT new-feature R&D)
   - *Professional services* — only include if the business has a services revenue line; skip otherwise
5. **Gross profit & gross margin** — revenue minus total COGS
6. **Employment costs (definition block)** — headcount by role, annual salary, employer NIC, on-costs, plus a *COGS allocation* row per role (% to COGS-maintenance, % to COGS-support — the remainder is non-COGS and flows into OpEx). The Total Employment cost is a memo line — it flows into EBITDA via COGS and OpEx, not directly.
7. **Operating expenses (OpEx)** — everything NOT directly required to deliver each unit, listed as **one flat itemised block** (not sub-categorised). One line per item, with coloured assumption cells for the overhead lines and white calculated cells for the salary references. Includes (but is not limited to):
   - The non-COGS portion of each role's salary (one white calculated line per role, referencing the Employment block)
   - Employer SS / NIC, employment expenses & benefits (one white calculated line each, referencing the Employment block)
   - Office / rent / coworking (coloured assumption)
   - Every software subscription (Google Workspace, GitHub, Linear, Figma, Notion, ChatGPT, CRM, etc. — one coloured line each)
   - Accounting retainer, payroll provider, bookkeeping software (coloured)
   - Legal fees (coloured)
   - Each insurance line (directors, employers' liability, public liability, professional indemnity — coloured, one line each)
   - Advertising / marketing spend (coloured)
   - Anything else specific to the business (coloured)
   - One subtotal at the bottom (Total OpEx)
8. **EBITDA** — gross profit minus total OpEx — the bottom line each month

**Critical:** the person almost certainly has not thought about all of these categories in detail, and they may not know what gross margin, COGS, or EBITDA means. Coach them through each one. Don't assume knowledge of finance terminology — explain it plainly the moment you introduce a term. Use the Lean Canvas's cost structure and revenue streams blocks as starting material, not as complete answers.

**Why this structure matters:** investors and operators judge a SaaS business by its gross margin — which only makes sense if COGS includes everything directly required to deliver the service (hosting, cloud, support, maintenance-dev work). Treating infrastructure or maintenance as separate "below the line" blocks inflates gross margin and hides the real unit economics. The fractional-allocation approach lets salaries stay defined in one place (Employment) while still showing up correctly classified in COGS vs OpEx. Overheads, by contrast, only ever flow into OpEx — so they live there directly as coloured assumption rows, not in a separate definition block.

**Why OpEx is flat, not sub-categorised:** at pre-seed/seed stage, splitting OpEx into Sales & Marketing / G&A / R&D is theatre. Role allocations are guesses, founders span every bucket, and a single hire reshapes the picture next quarter. What matters for decisions at this stage is **total OpEx** (burn rate) and **gross margin** (unit economics). Keep the granular COGS allocation — that earns its keep by making gross margin honest. Drop the OpEx sub-categorisation — it's GAAP convention that only starts paying off at Series A+, when LTV:CAC, magic number, and R&D efficiency ratios actually drive investor decisions. If the person specifically asks for the SaaS-standard S&M / G&A / R&D breakdown (e.g. they're preparing for a Series A raise), offer it as a follow-up.

## Before you start: prerequisites

This skill builds directly on the Lean Canvas and (optionally) the Value Proposition Canvas. The Lean Canvas's **Revenue Streams**, **Cost Structure**, and **Channels** blocks, and the **LTV:CAC** reasoning from the `pressure-test-business` skill, are essential inputs to this model.

Check the current working directory for:

- A Lean Canvas: `lean-canvas.md` or similar
- A Value Proposition Canvas: `value-proposition-canvas.md` or similar

**If you find a Lean Canvas**, read it fully before asking anything. Pre-fill everything you can: pricing model, price point, LTV estimate, CAC budget, cost categories, and team composition. Tell the person: "I've read your Lean Canvas — I'll pull in your pricing, cost structure, and assumptions as a starting point, and we'll sharpen them into a real model."

**If you don't find a Lean Canvas**, stop. Tell the person plainly: "A financial model needs a business model underneath it. Let's run `/pressure-test-business` first to nail the revenue model, pricing, and cost structure — then building the numbers will be much faster and much more honest." Do not proceed without it.

Even with a Lean Canvas in hand, do not copy fields verbatim. The canvas has high-level shapes; the model needs real numbers. Every number you pull from the canvas needs to be turned into a monthly figure with a specific assumption behind it.

## Briefly orient the person — without lecturing

Two sentences, plain language. Something like: "We're going to build a month-by-month P&L for your first year — revenue, costs, and what's left over. The output is one live Excel sheet, organised top-to-bottom in blocks: clients, revenue, costs, EBITDA. Coloured cells are your editable assumptions; white cells are formulas — change a coloured cell and everything underneath recalculates. I'll take you through it block by block — no finance background needed." Then go. Don't explain the whole structure upfront.

## The interaction model

Same coaching style as `distill-idea` and `pressure-test-business`. One question at a time. Plain language. Push back on vague or wishful answers. Get to a number for every assumption — even a rough one, explicitly marked as a guess.

Core rules:

1. **One question at a time.** Ask, wait, react, then ask the next. Never present a wall.

2. **Cut filler.** One sentence of reaction, then the question. Lead with substance.

3. **Always get a number.** Finance is built on numbers, not directions. "We'll grow quickly" is not a number. "We'll add 8 clients a month" is. If they don't know, help them reason toward a number: "You said you'll target architects in London first. How many outreach calls can you realistically make in a week? What conversion rate would you be disappointed with?" Push to a number they can defend.

4. **Push on optimism.** Early-stage founders systematically over-estimate revenue and under-estimate costs and time. Name it warmly when you see it: "That's 20 new clients a month from month 1 — that would be exceptional. What's your channel for finding them, and how long does a sale take? Let's make sure the number is reachable." Don't cap their ambition, but make sure the plan is honest.

5. **Every input is its own row, in its own coloured cell.** One thing per row, named in column A (e.g. *Opening clients*, *Monthly churn rate*, *Price per token*, *CEO annual salary*). Coloured background = editable assumption; white = formula. Nothing outside the coloured cells is a hard-coded number — all white cells are formulas referencing coloured cells in the same column. This connects directly to the assumptions-mapping exercise: any coloured cell can be challenged or replaced as evidence comes in.

6. **Explain every finance term the moment you use it.** Do not assume the person knows what gross margin, EBITDA, churn, or burn rate mean. One sentence of plain-language explanation when you first use a term, then move on.

7. **Stay warm.** Relentless but encouraging. A number that turns out to be wrong is better than no number — it's something to test against reality.

## Adapting the model to the business type

The model structure adapts based on the revenue model from the Lean Canvas. Work out the model shape before you start asking questions, and tell the person which shape you're using.

**SaaS / subscription (B2B):** Customers are businesses; users are people within each business. Revenue = price per customer per month × closing customer count. Direct costs = variable cost per user (compute, API calls, etc.).

**SaaS / subscription (B2C):** Simpler — customers are end users. Revenue = price per subscriber × subscriber count. Direct costs = cost to serve per subscriber (hosting, support).

**Usage-based / consumption:** Revenue = price per unit × units consumed. Volume is driven by customer count × usage rate per customer. Direct costs mirror the revenue structure.

**Marketplace / transaction:** Revenue = take rate × GMV (gross merchandise value). GMV = transaction count × average transaction value. Direct costs = payment processing, fraud, support per transaction.

**One-time purchase / project:** Revenue = price per project × projects per month. No recurring base. Customer count matters less; pipeline matters more.

**Services / consulting:** Revenue = day rate × billable days × consultants. Capacity-constrained. Margin is mostly gross, not unit-economics-driven.

**Mixed:** Take the primary model for the first year. Secondary streams can be added as a separate line once the primary is modelled.

If the Lean Canvas doesn't make the model shape obvious, ask: "Looking at your revenue model — is a customer paying you the same amount each month, paying per use, or paying once?" Before building anything.

## The flow

Do not announce the structure upfront. Move through it conversationally, section by section.

### 0. Open and orient

Read the Lean Canvas (if found). Brief orientation sentence. Then immediately move to step 1.

### 1. Nail the revenue model shape

If the Lean Canvas has a clear revenue model, confirm it: "Your canvas has you on a monthly subscription at £[X] per client — using that as the base. Does that still feel right?" If it's ambiguous or the canvas has multiple options, ask now (one question).

Once confirmed, tell the person the model shape you're using: "So we're modelling B2B SaaS — I'll track clients, users per client, and monthly subscription revenue. Does that match how you're thinking about it?"

### 2. Pricing

Pull the price point from the Lean Canvas if it's there. If it's a specific number, confirm it. If it's a range or a guess, push to a single starting number: "The canvas has £500–1,000/month. For the model, pick one starting price — what would you charge the first client today? We can model a price increase later."

For usage-based models, you need two numbers: the price per unit and the expected volume per customer per month. Get both.

Each pricing input becomes one coloured row on the sheet (e.g. *Price per client per month*, or *Price per unit* + *Units per client per month* for usage-based).

### 3. Customer growth assumptions

This is the hardest block to get right and the most impactful. Go slowly.

**Model new clients via a simple two-channel funnel: inbound and outbound.** Don't just ask "how many new clients per month?" — that hides the drivers. Instead, model two parallel mini-funnels (whichever apply) that each produce paying customers, then sum them into *Additions*. This makes the **flywheel/compounding effect** visible: when channel volume grows or conversion improves, paid customer additions move in a way the person can reason about.

Two channels only — keep it simple:

- **Inbound** — anything where the customer comes to you: website visits, organic search, content, referrals, inbound pilot enquiries, signups from a waitlist.
- **Outbound** — anything where you go to the customer: LinkedIn messages, cold emails, conference outreach, founder-led direct sales.

Each channel is **one volume row + one conversion rate row + one calculated paying-clients row** — that's it. If the person genuinely doesn't run one of the two channels, omit it.

For each channel:
- A **coloured volume row** — the top-of-funnel count for that channel each month (e.g. *Inbound visits / leads*, *Outbound messages sent*). Twelve monthly cells the person can edit.
- A **coloured conversion rate row** — the blended conversion from top-of-funnel to paying client. If the real funnel has multiple steps (reply → call → pilot → paid), collapse them into one compound rate and label the row as compound (e.g. *Outbound → paid rate (compound)*). Twelve monthly cells so each month's rate can shift.
- A **white calculated row** — `volume × conversion rate` = new paying clients from this channel.

Then a **white total row** — *New paying clients (total)* = inbound + outbound — feeds *Additions* in the client-count block.

Walk the person through it. **Don't assume they know the terms "inbound" and "outbound"** — explain plainly with examples the first time you use them:

- "There are really only two ways customers find you. **Inbound** is when they come to you — they land on your website, they hear about you from a friend, they sign up off a waitlist, someone fills in a pilot enquiry form. **Outbound** is when you go to them — you send a LinkedIn message, a cold email, you meet someone at a conference, you ring them up. Which of these do you think you'll be doing in year 1? Could be one, could be both."
- "Let's do inbound first. That's people who turn up on their own — through your website, search, word of mouth, that kind of thing. In month 1, realistically how many of those will you get? Think how many visits, signups, or enquiries — whichever number you can picture. And of those, what fraction will end up paying? For a self-serve product, 2–5% of trials converting to paid is typical; if it's a pilot enquiry funnel, conversion can be much higher."
- "Now outbound — that's the stuff where you do the reaching out. LinkedIn DMs, cold emails, intro requests, conversations at events. How many of those touches can you realistically do each month given your time? And what fraction of those end up paying you? End-to-end outbound conversion (message → paying customer) is often 0.5–2% — there's a big drop-off at each step, so the compound number stays small. Be honest."
- "As the year progresses, what changes? Does volume grow because you're hiring a salesperson, publishing more content, or building brand? Do conversion rates improve as the product matures and your pitch sharpens?"
- "What's your churn assumption — what fraction of clients will you lose each month?" (Explain churn if needed: "Churn is the percentage of clients who stop paying each month. 10% monthly churn means you lose 1 in 10 clients every month — that's brutal. 2% is more typical for a B2B SaaS product.")

The point isn't precision — it's making the **drivers** visible. A founder who sees "new clients = inbound × inbound rate + outbound × outbound rate" understands which lever to pull to grow the business. A single "new clients per month" cell hides all of that.

Useful benchmarks to offer if they're stuck (offer these as references to reason from, not targets):
- B2B SaaS early-stage: 1–3% monthly churn is good, 5–10% is a warning sign
- First-month new clients: usually 2–10 for founder-led outbound with no brand yet
- Monthly growth rate that feels realistic for an early-stage startup: 10–25% MoM in early months, slowing to 5–10% as the base gets larger

### 4. Usage / volume metrics (if applicable)

For usage-based and SaaS models, you need the usage rate per customer or user per month. This drives both revenue (if usage-priced) and direct costs.

- "How many [units — sessions / API calls / scans / transactions] does a typical client generate per month?"
- "If you have 10,000 MAU [monthly active users] per client, how often does each one use the product? And how much compute / how many tokens does each interaction consume?"

If they genuinely don't know: "That's fine — it's almost always an assumption at this stage. Give me your best guess, and you can revisit the cell once you have early users." Put it in as a coloured input row.

### 5. Cost of Goods Sold (COGS)

What it costs to deliver each unit of revenue. The COGS block has up to four sub-blocks — *Fixed costs of delivery*, *Variable costs of delivery*, *Customer support*, *Development & maintenance* — each with its own subtotal. (A fifth, *Professional services*, is added only if the business has a services revenue line; skip it otherwise.) Pull from the Lean Canvas cost structure where you can.

Explain the framing once, plainly: "COGS — cost of goods sold — is everything you'd be spending **specifically to deliver the service to each subscriber**. Hosting, storage, compute, the developer time spent maintaining the running product, the cost of a support team if you had one. We're separating these from operating expenses like marketing, admin, or new-feature R&D, which we'll do further down. The reason matters: gross margin only tells the truth when delivery costs are properly inside COGS."

**The most important thing to get right in COGS is the split between fixed and variable.** This is the one founders most often muddle, and it's the only sub-categorisation that earns its keep at this stage:

- **Fixed costs of delivery** don't change with volume in the short term — the always-on platform fees you'd pay even with zero customers (Vercel Pro base, Supabase Pro base, Sentry, the base DB plan). Whether you serve 10 customers or 100 this month, the bill is the same.
- **Variable costs of delivery** scale with customers or usage — inference API spend, storage as the data set grows, bandwidth, serverless compute, payment-processing fees, materials per unit, logistics per delivery, PaaS metered overage above included tiers. Double the usage and (roughly) double the cost.

Don't subdivide further by provider type (hosting vs cloud vs per-call API) — that's noise at this stage. The only question that matters per line is **"does this scale with usage, yes or no?"**

**Many services are both.** Modern PaaS — Vercel, Supabase, Neon, Render, Cloudflare — almost always have a flat base fee *plus* metered overage. When that's the case, **split the service into two rows**: the base fee goes in *Fixed*, the metered/usage component goes in *Variable* with its own driver. Don't squash them into a single "what I expect to pay" estimate — separating them is what makes the model honest as volume grows.

Coach the person toward **sensible, simple variable-cost assumptions** that genuinely tie to their business model. For each variable line, ask:

1. **What does it scale with?** Pick a driver from a row that already exists higher up in the model — total tokens/month, total transactions, total active users, total GB stored. Don't invent a new driver.
2. **What's the rate per unit of that driver?** A single coloured cell. If the rate steps up or down across tiers, pick the rate at expected month-12 volume and note it as an estimate.
3. **Can it be modelled as `rate × volume`?** If yes, that's the row. If it needs a piecewise formula (free tier then paid), keep it simple — use the paid rate from month 1 and flag in the honest read that the early months overstate cost slightly.

Use your judgement about the offering. A per-call AI product is dominated by inference cost per session — model it as `tokens × $/token`. A marketplace is dominated by payment processing — `GMV × take rate`. A logistics business is dominated by per-delivery materials and fulfilment. Find the one or two variable lines that actually move with volume; don't manufacture variability for costs that are genuinely fixed.

**When in doubt, default to Fixed.** A flat coloured row is simpler to reason about than a rate × driver — and the user can always promote a line to Variable later if usage data shows it's actually scaling. Reserve Variable for lines where there's a clear, defensible driver already in the model and a rate the person can name.

Walk through each sub-category. Skip the ones that don't apply.

#### 5a. Fixed costs of delivery

The always-on platform fees — what you'd be paying every month even with zero customers, just to keep the lights on. The detailed inference process for proposing the stack is in section 7 — use it now to figure out the right services. The fixed line items live here.

Each fixed-fee service is one coloured row (e.g. *Vercel Pro (base)*, *Supabase Pro (base)*, *Sentry*, *Render web service base*) with the monthly amount. Hold flat across the year unless the plan is being explicitly upgraded.

If a service has both a flat base fee *and* metered usage above it (most modern PaaS), only put the base fee here. The metered/usage component belongs in 5b with its own driver.

#### 5b. Variable costs of delivery

Anything that scales with customers or usage — inference / API spend, storage, bandwidth, serverless compute, PaaS metered overage, payment processing, materials, logistics, per-call fees. This sub-block should visibly grow month-over-month as the business scales; if every cell here is flat, something's miscategorised.

Each variable line is modelled as **two rows**: one coloured rate row + one white `rate × driver` calculation row, where the driver references a volume row higher up in the model.

Common patterns to walk through (skip what doesn't apply):

- **Inference / per-call API spend (AI products):** Rate = $/1k tokens (or $/generation). Driver = total tokens (or calls) per month from the usage block. Benchmark: GPT-4o ~$0.01–0.03 per 1k tokens, so 1k tokens/session × 10 sessions/user/month ≈ $0.10–0.30 per user per month.
- **Storage (S3 / R2 / GCS / Supabase):** Rate ≈ $0.015–0.023 per GB/month. Driver = total stored GB (often `active users × GB per user`).
- **Bandwidth / egress:** Rate = per-GB or per-million-requests. Driver = active users or requests.
- **Serverless compute (Lambda / Cloud Run / Fargate):** Rate = per-invocation or per-GB-second. Driver = total invocations or active users.
- **PaaS metered overage (Vercel function invocations, Supabase / Neon DB compute):** Model as a per-active-user rate beyond the base plan's allowance — keep it simple.
- **Payment processing (marketplaces / transactional):** Rate = 1.4–2.9% + fixed fee. Driver = GMV or transaction count.
- **Materials / fulfilment (physical / hardware):** Rate = £/unit. Driver = units shipped.
- **Logistics / consumables (services / rental):** Rate = £/delivery. Driver = deliveries per month.

For each line, prefer the simplest model that captures scaling behaviour honestly — one coloured rate × one driver row. Don't model tier-by-tier pricing; pick the rate that applies at expected month-12 volume.

**Sanity check before moving on:** is the month-12 number meaningfully larger than month 1 for at least one row in 5b? If not, the variable costs aren't actually variable — go back and tie one of them to a real driver.

#### 5c. Customer support

For most early-stage products this is **nil** — no dedicated support team yet. Confirm with one question: "Is there anyone on payroll whose job is product support, or is that founder time at this stage?" If founder time, leave this sub-block empty and mention it in the honest read.

If they do have support roles: each support person contributes a fractional row = `support % × monthly salary` (the salary lives in the Employment block; the allocation % lives there too — see section 6). Coloured rows for any support-specific tooling (Intercom, Zendesk).

#### 5d. Development & maintenance

The portion of developer salaries spent **maintaining the running product** (fixing bugs, on-call, infrastructure ops, keeping the lights on) — NOT building new features. The new-feature portion of dev salaries flows into OpEx.

Ask: "How many developers will be on the team in year 1? And of each developer's time, what % is on ongoing maintenance/ops vs new-feature work? An early-stage product might be 70/30 in favour of new features at first, shifting toward more maintenance as the product matures."

Each developer's contribution to COGS is `maintenance % × monthly salary` (one white calculation row per developer, referencing the salary cell in the Employment block and the allocation % cell in the same block).

#### 5e. Professional services *(only if applicable)*

Skip this sub-block entirely unless the business has a services revenue line (consulting, implementation, training). If it does, the direct cost of delivering that revenue goes here — implementation staff salaries (fractional), travel, etc.

#### Computing gross margin

Sum all COGS sub-categories → Total COGS → Gross profit = Revenue − Total COGS → Gross margin = Gross profit / Revenue.

Explain: "Gross margin is the % of each pound of revenue that's left after delivery costs. A good SaaS business should be 70–85%. A services business 40–60%. A marketplace 60–80%. If yours is below 50% in steady state, the unit economics need work."

If gross margin is below 50%, flag it: "That's tighter than typical for this model type — let's understand why before we build the rest."

### 6. Team / employment costs (definition block)

This is usually the biggest cost line. The Employment block is the **single source of truth** for salaries — but the total doesn't flow directly into EBITDA. Instead, each role gets allocated to functional categories (COGS-maintenance, customer support, S&M, G&A, R&D), and those allocated fractions appear in the COGS and OpEx classification blocks. Explain this once: "We define each person's salary here. Then for each role we'll set a functional allocation — what % of their time is on which type of work. Those percentages drive how their cost shows up in COGS vs operating expenses."

**First, map the headcount plan over the year.** Ask month by month who joins and when — don't assume everyone starts day 1.

Start with: "Walk me through your team for the first year. Who's in from day one, and who do you plan to hire as you grow? Give me names or roles and roughly when they'd join."

Then for each role:
- Salary (annual, gross). If they don't know market rates, offer rough anchors: "A junior engineer in London typically costs £40–60k. A senior engineer £70–90k. A sales/SDR role £30–40k base plus commission. Founder salaries at early stage are often £30–40k for cashflow reasons."
- When they start (which month)
- Whether they're full-time or part-time

**Then ask for each role's COGS allocation.** Only two coloured inputs per role — the remainder is automatically non-COGS and flows into OpEx:

| Bucket | Goes into | Typical examples |
|---|---|---|
| COGS — Maintenance | COGS (5d) | Engineer time on bug-fixing, on-call, ops, registration pipeline supervision, keeping the running product alive |
| COGS — Support | COGS (5c) | Customer support engineer answering tickets |
| *Non-COGS (calculated remainder)* | OpEx (flat) | Everything else: new-feature R&D, sales & marketing, admin, fundraising, hiring |

Ask: "For [Role], what % of their time goes specifically into keeping the live product running — maintenance/ops/pipeline work — and what % into customer support? Everything else (new features, sales, admin) is non-COGS by default and lands in OpEx as a single salary line. It's OK to estimate."

Common patterns to suggest if they're stuck:
- **CEO/founder:** 10% COGS-maintenance, 10% COGS-support, 80% non-COGS (sales + admin + everything else)
- **Engineer at an early-stage product:** 30% COGS-maintenance, 0% support, 70% non-COGS (new-feature R&D)
- **Ops / infrastructure / pipeline engineer:** 80–100% COGS-maintenance, 0% non-COGS
- **Customer support specialist:** 0% maintenance, 100% support, 0% non-COGS
- **Sales rep / marketer / commercial:** 0% COGS, 100% non-COGS

Each role gets **one coloured row with two cells** (COGS-maintenance %, COGS-support %) plus a calculated "Non-COGS %" remainder cell — sum should equal 100%.

**Calculate employment costs on top of salary.** Most founders forget these:
- **Employer National Insurance Contributions (UK):** 13.8% on earnings above £9,100/year (approximately 6.5% effective rate across a typical salary). Use 6.5% of total salaries as a rough figure, and explain this if needed. (Jersey has a different formula — 6.5% on the first ~£5,800/month, then 2.5% taper — use the local formula where appropriate.)
- **Employment expenses / benefits:** Pension contributions (3% minimum employer), training, equipment. Add 5% of salary as a conservative estimate.
- **Health insurance / other benefits:** Optional but common in tech. £300–500/employee/month if included.

Give them the total employment cost per person so they can see the true cost: "A £50k salary typically costs you around £56–58k all-in (salary + NIC + pension), plus any benefits on top."

**The Total Employment cost in this block is a memo line.** It does NOT subtract directly into EBITDA — it flows in via the COGS and OpEx classification blocks (which reference the per-role salary × allocation %). Add a *Check row* below the total: `Total employment − (sum of all allocated rows across COGS + OpEx)` should equal zero. If it doesn't, an allocation is off.

### 7. Infrastructure and compute (feeds COGS sub-blocks 5a + 5b)

This is the inference process for **what stack the product needs** and **what each service costs**. The resulting line items don't get their own separate block in the P&L — they live inside COGS, split between *Fixed costs of delivery* (5a, always-on base fees) and *Variable costs of delivery* (5b, usage-driven components).

**The person almost certainly does not know cloud product names or pricing tiers.** Your job is to understand what their product needs to do, translate that into a sensible stack of services, and present a costed estimate using your own working knowledge of common provider pricing — not ask them to pick a SKU.

#### Step 7a: Infer what you can from the Lean Canvas, then confirm

Don't start with a blank-slate questionnaire. Before asking anything, **read back through the Lean Canvas** (and Value Proposition Canvas if present) and infer as much of the infrastructure shape as you can. The Solution, Unique Value Proposition, Customer Segments, and Key Metrics blocks usually tell you most of what you need: what the product does, who uses it, how often, and what it has to do well. Use those to make a working hypothesis about the stack — then present it back and ask the person to confirm or correct.

For each dimension below, follow this pattern: **infer → propose → confirm or correct**. Only ask an open question if the canvas genuinely doesn't give you enough to make a reasonable guess. Group your questions — one combined message that lays out your hypothesis and asks for confirmation is much better than five separate blank questions.

**Compute / hosting:**
From the canvas, you can usually tell whether this is a web app, mobile app, API, or something more bespoke. Propose what you think it is: "Reading your canvas, this looks like a web app aimed at [segment] — so I'm assuming a browser-based frontend with a backend API behind it, hosted somewhere like Vercel or Render. Does that match how you're thinking about building it?" If the canvas mentions a specific tech (Next.js, React Native, Python service), lean into that and suggest a matching host.

**Database:**
The Solution and Key Metrics blocks usually tell you what data is being stored and queried. If the product clearly tracks users, transactions, or relational records, propose a relational database (Supabase / Neon / RDS Postgres). If the canvas describes content-heavy or unstructured data (documents, conversations, embeddings), propose accordingly. Confirm with one question: "Given you're tracking [X] and [Y], a Postgres database via Supabase is the simplest fit — agree, or have you got something else in mind?"

**File / object storage:**
If the canvas mentions uploads, generated outputs, images, recordings, or documents, assume object storage is needed and propose Supabase Storage / S3 / R2. If nothing in the canvas suggests files, ask once to confirm: "I don't see anything in the canvas about file uploads or generated outputs — is that right, or am I missing something?"

**AI inference (if applicable):**
If the canvas mentions AI, ML, generation, summarisation, classification, or anything like it, propose the most likely route (external API for LLMs, hosted inference for custom models). Say what you're assuming: "Your canvas mentions [AI feature] — I'm assuming you'll call an external LLM API (Anthropic / OpenAI) rather than self-host. That's a direct cost in step 5 rather than infrastructure. Sound right?"

**Background work / long-running jobs:**
This is the most commonly missed cost and often *isn't* explicit in the canvas — but you can often infer it from the Solution. Look for: scheduled reports, transcription, document processing, video/audio handling, batch jobs, training, scraping, anything that obviously takes more than a few seconds. Propose: "Based on [specific feature from the canvas], you'll need something to handle [that work] in the background — that's typically a worker on Render / Fly / Railway, or a serverless job. I'm pencilling in a small worker. Anything else that runs longer than a quick request?"

**Other things to probe (only if relevant given the canvas):**
- Search / vector DB — propose if the canvas mentions search, recommendations, or RAG
- Transactional email — propose Resend or similar if the product clearly sends notifications, receipts, or invites
- SMS — propose Twilio if the canvas mentions phone-based flows
- CDN — propose if the canvas implies a global audience or media-heavy delivery
- Auth — propose Supabase Auth / Clerk / Auth0 if the canvas implies user accounts (almost always yes)
- Observability / error tracking — propose Sentry as a sensible default for any product going live

**Pull it together into one proposal.** Once you've inferred everything you reasonably can, present the proposed stack as a single block: "Here's the stack I'd assume from your canvas: [Vercel frontend + Supabase backend + Resend email + Sentry errors + small Render worker for background jobs]. Anything you'd change, anything I've missed, or anything you've already picked differently?" Then cost it out in step 7b.

#### Step 7b: Build a costed estimate from working knowledge

Once you understand the shape of the product, propose a sensible stack and cost it out using your own knowledge. There's no single right stack — match the choice to where the person already is (e.g. if they mentioned Next.js, lean toward Vercel; if they mentioned Postgres, lean toward Supabase / Neon / RDS) and to where they'll likely be in 12 months.

**Common early-stage stacks and rough monthly costs (use as your starting reference — all figures are estimates that must be verified against current pricing):**

- **Vercel** — Frontend / Next.js hosting. Hobby free, Pro ~$20/user/month, bandwidth and function invocations metered above included limits. Good for low-medium traffic web apps; can get expensive at scale or with heavy serverless function usage.
- **Netlify / Cloudflare Pages** — Similar to Vercel; Cloudflare Pages has more generous free tier and cheaper bandwidth.
- **Supabase** — Postgres + auth + storage + edge functions. Free tier for hobby, Pro plan ~$25/month per project + usage. Good early-stage default for a relational backend.
- **Neon / PlanetScale** — Managed Postgres / MySQL. Free tiers for small workloads, paid plans typically start ~$20–25/month and scale with storage and compute.
- **Render / Fly.io / Railway** — Container hosting for always-on web apps and workers. Typical small service ~$7–25/month per service.
- **AWS / GCP / Azure** — More control, more complexity. A small production setup (one small VM or container service + managed Postgres + object storage + load balancer) typically lands in the $50–200/month range early on, scaling with traffic.
- **Cloudflare R2 / AWS S3 / GCS** — Object storage. Roughly $0.015–0.023 per GB/month for storage; R2 has no egress fees, S3/GCS charge for egress.
- **Long-running jobs / workers** — Often the missed cost. Options include a small always-on worker on Render/Fly/Railway (~$7–25/month), AWS Fargate or GCP Cloud Run jobs (pay-per-second of compute), or a dedicated VM (~$20–80/month for something modest). If they need GPUs for ML inference, costs jump sharply — H100/A100 instances can run $1–4/hour, so even part-time use can dominate the infra bill.
- **Transactional email** — Resend, Postmark, SendGrid all offer free tiers up to a few thousand emails/month, then ~$15–30/month for 50k.
- **Auth-as-a-service** — Clerk, Auth0, WorkOS. Often free under a few thousand MAUs, then $25–100+/month.
- **Observability / error tracking** — Sentry, Logtail, Datadog. Sentry typically $26+/month at small scale; Datadog gets expensive fast (per-host pricing).
- **Vector DB (if RAG / search)** — Pinecone starter ~$70/month; Supabase pgvector or self-hosted ~free; Qdrant Cloud entry tier ~$25/month.

**When in doubt, propose the simplest stack that works and flag where it will need to be revisited at scale.** A common early-stage shape is something like: Vercel (frontend) + Supabase (DB + auth + storage) + Resend (email) + Sentry (errors) — total often £80–150/month early on, before usage scaling.

When you compute monthly costs:
- Scale to the **month 1** and **month 12** customer/usage figures from earlier in the conversation. Infrastructure often steps up as the business grows; model at least two levels (early / later).
- Apply each service's free tier where you can identify one, but flag that free tiers shift frequently.
- Quote in GBP using ~$1 = £0.80 for USD-priced services, and note the exchange rate.

**Crucially: all figures here are estimates from working knowledge, not fetched from current pricing pages.** Flag verbally that the infrastructure cells are estimates that should be checked against current pricing before relying on the model. If the person wants higher confidence, offer to look up the current pricing page for any specific service.

#### Step 7c: Present the costed infrastructure estimate

Present a clear breakdown — don't just give a total. Structure it as:

```
Infrastructure estimate (proposed stack):

| Service | Purpose | Early months (M1–M3) | Later months (M10–M12) |
|---|---|---|---|
| [e.g. Vercel Pro] | Frontend hosting | £X/month | £Y/month |
| [e.g. Supabase Pro] | Database + auth + storage | £X/month | £Y/month |
| [e.g. Render worker] | Background jobs | £X/month | £Y/month |
| [Other services] | ... | ... | ... |
| **Total infrastructure** | | **£X/month** | **£Y/month** |

Exchange rate used: $1 = £0.80.
All figures are estimates from working knowledge — verify against current
pricing pages before committing to these numbers.
```

Then ask one sanity-check question: "Does this stack and rough shape feel right, or have you already picked something different? And do any of these numbers look off vs. what you've seen?" If they say a number looks wrong or they want firmer numbers, offer to fetch the current pricing page for the specific service in question.

**Classify each line into COGS 5a (Fixed) vs 5b (Variable)** before moving on, and **split hybrid services that have both components into two rows** — one in each. The rule:

- Always-on fees that don't change with volume (Vercel Pro base, Supabase Pro base, Sentry, Resend base tier) → *Fixed costs of delivery (5a)* as a single flat coloured row.
- Costs that clearly scale with usage (S3 storage, Lambda / Cloud Run invocations, inference API spend, bandwidth, DB compute overage, payment processing) → *Variable costs of delivery (5b)* as a coloured rate row + a white `rate × driver` calculation referencing a volume row higher up.
- **Hybrid services (common for modern PaaS — Vercel, Supabase, Neon, Render, Cloudflare):** the base plan goes in 5a; the metered/overage component goes in 5b with an explicit driver. Don't squash them, or the model will silently understate cost at scale.

When in doubt, default to **Fixed (5a)** — a single coloured row is simpler to reason about than a rate × driver. Only move a line to Variable when there's a clear, defensible driver and rate.

### 8. Operating expenses (OpEx — flat itemised block, including all overheads)

This block is the single home for everything that isn't COGS: the non-COGS portion of salaries (calculated, white, referencing the Employment block) plus every overhead line as its own coloured assumption row. **There is no separate Overheads block** — overheads only ever flow into OpEx, so they're listed here directly. No sub-categorisation: one flat itemised block with a single subtotal at the bottom.

The reasoning: at pre-seed/seed stage, splitting OpEx into Sales & Marketing / G&A / R&D is theatre. Allocations are guesses, founders span every bucket, and roles shift every quarter. What matters for decisions is **total OpEx** (the burn rate) and **gross margin** (the unit economics). The granular COGS allocation already earns its keep by making gross margin honest — the OpEx breakdown adds maintenance burden without changing any decision. If the person is preparing for a Series A raise and a VC explicitly wants the SaaS-standard breakdown, offer it as a follow-up.

Walk through the overhead lines with the person. Capture every line as its own coloured row — don't lump categories together. Investors and operators want to see what you're actually spending money on:

- **Office:** "Are you working remotely, hot-desking, or taking office space?" (Full office in London: £1,000–5,000+/month. Coworking desk: £200–500/person/month. Remote: £0 for the company.)
- **Software subscriptions** — one line per tool the team uses: Google Workspace, GitHub, Linear, Figma, Slack, Notion, ChatGPT, CRM (Attio/HubSpot), Mobbin, etc. Ask the person to list their stack; each is its own row. Typically £20–100/tool/month at small team scale.
- **Accounting & payroll:** Accountant retainer (£300–1,000/mo), payroll provider (£30–100/mo), bookkeeping software (Xero/QuickBooks ~£30/mo).
- **Legal:** Ongoing contract review, incorporation top-ups, regulator filings. Early stage £200–1,000/mo depending on activity.
- **Insurance:** Directors & officers, employers' liability, professional indemnity, public liability. Each as its own row.
- **Advertising / marketing spend:** Pull the CAC budget from the Lean Canvas. "Your canvas has a CAC budget of roughly £X — does that translate into a monthly marketing spend?"
- **Other:** Anything else specific to the business — RTK GPS subscriptions, mobile data SIMs, vehicle running costs, server colocation, etc.

Rows in the OpEx block (in this order):

- **Non-COGS salary per role** (one white calculated row per role) = `(1 − COGS-maintenance % − COGS-support %) × monthly salary`, referencing the Employment block. Label each by role name.
- **Employer SS / NIC** (white, references the SS row in Employment block)
- **Employment expenses & benefits** (white, references the row in Employment block)
- **Every overhead line** — one **coloured assumption row** each (Office, every software subscription, Accountant, Payroll, Legal, each insurance line, Marketing spend, and anything else from the list above). Direct input — no references to a separate block.
- **Total OpEx** (white, bold, top-bordered) — `=SUM` of all rows above.

A **check row** should reconcile: `Total Employment − (allocations into COGS + non-COGS salary rows in OpEx + SS / NIC + employment expenses in OpEx) ≈ 0`. If it doesn't, an Employment-derived reference is missing somewhere. (Overheads need no check — they live in only one place.)

### 9. Assemble the model as a live Excel sheet

Once all inputs are collected, generate `financial-forecast.xlsx` by writing and running a short Python script with `openpyxl`. The model is a **single sheet**, laid out top-to-bottom as **stacked blocks**. Each block contains its own assumption rows and its own derived calculation rows — the two are interleaved within the block, not separated into distant sections. Only one version of the model is produced — no upside/downside tabs.

The visual contract:

- **Assumption cells = coloured background** (the editable inputs). Use a single accent colour for every assumption — pale yellow `FFF2CC` is a good default. Do not vary the colour by category or by confidence; one assumption colour is enough.
- **Calculated cells = plain white background.** Every white cell is an Excel formula referencing coloured cells (or other white cells) in the same column.
- **Block header rows = bold** in column A, no fill needed.
- **Total / subtotal rows = bold**, white background, with a **thin black border along the top edge of every cell in the row** (across columns A through Q). This is the standard finance-model convention for "this row sums what's above it" and makes the structure scannable at a glance.
- A small **KEY block at the very bottom** shows one example coloured cell labelled *Assumption* and one white cell labelled *Calculated*, so anyone opening the file can see the convention.

#### Run the build script with `uv` (no global installs)

Do **not** install `openpyxl` into the user's system Python. Use `uv` to run the build script in an isolated, auto-managed environment. The script declares its own dependencies inline using PEP 723, and `uv run` handles everything else — no `pip install`, no manual venv, no pollution of the user's environment.

**Step A — confirm `uv` is available** (`command -v uv`). If it's missing, stop and tell the person plainly:

> "I'd like to use `uv` to build the spreadsheet — it's a Python tool runner that handles dependencies in an isolated cache instead of installing anything into your system Python. Install it once with `brew install uv` (macOS) or follow the instructions at https://docs.astral.sh/uv/ for other platforms, then we'll continue. It's a single binary and uninstalling is just `brew uninstall uv`."

Wait for confirmation before proceeding. Do not fall back to `pip install` — `uv` is the right tool for this and asking the user to install it once is a much better trade than touching their system Python every time the skill runs.

**Step B — write `build_forecast.py`** with a PEP 723 header at the top declaring `openpyxl` as a dependency:

```python
# /// script
# requires-python = ">=3.10"
# dependencies = [
#   "openpyxl>=3.1",
# ]
# ///
"""Build financial-forecast.xlsx from the assumptions collected in the interview."""
import openpyxl
from openpyxl.styles import PatternFill, Font, Border, Side
# ... rest of the build logic ...
```

**Step C — run it** with `uv run build_forecast.py` from the current working directory. The first run downloads `openpyxl` into `uv`'s shared cache (typically `~/.cache/uv/`) — subsequent runs reuse that cache and are near-instant. Nothing is written into the user's project directory other than the output file `financial-forecast.xlsx`.

**Step D — sanity-check** by loading the workbook back in the same script (or a short follow-up) and confirming a representative formula cell contains a formula string (not a hard-coded value) and that at least one assumption cell has the expected fill colour.

**Ad-hoc inspections after the build** — when the person asks follow-up questions like "what does cell X contain?" or "did the formula land in row 47?" — do NOT spawn throwaway `verify.py` / `verify2.py` / `read_forecast.py` files into `/tmp` or the working directory. Two rules:

1. **Prefer an inline one-liner** via `uv run` so nothing is left on disk and `openpyxl` stays out of the user's system Python:

   ```bash
   uv run --with openpyxl python -c "
   import openpyxl
   wb = openpyxl.load_workbook('financial-forecast.xlsx')
   ws = wb.active
   print(ws['D11'].value)
   "
   ```

   Never reach for the system `python` / `python3` — every Python invocation in this skill must go through `uv run` so dependencies live in `uv`'s managed cache, not the user's environment.

2. **If a check is genuinely too long for `-c`** (multi-line analysis, repeated runs), use `mktemp` to get a unique scratch path that respects `$TMPDIR` on macOS (per-user, system-pruned) and `/tmp` on Linux — and delete the file when done:

   ```bash
   script=$(mktemp -t forecast_check.XXXXXX.py)
   # write the script body to "$script", then:
   uv run --with openpyxl python "$script"
   rm "$script"
   ```

   This avoids the `verify.py`, `verify2.py`, `verify3.py` pile-up pattern and keeps scratch files out of predictable, world-readable locations.

You can keep `build_forecast.py` in the working directory as a build artefact, or delete it after a successful run — the user's choice. The persistent output is `financial-forecast.xlsx`.

#### Column layout

| Col | Purpose |
|---|---|
| A | Row label — the one thing the row represents (e.g. *Opening clients*, *CEO annual salary*, *Google Cloud (Kubernetes Engine)*). |
| B | **Scalar anchor** (when one value drives the whole row — e.g. *CEO* annual salary `£35,000` lives in `B`, and each monthly cell in D–O is `=$B$<row>/12 * <headcount cell>`). Leave blank if the row has no scalar anchor. |
| C | "Opening" column — used for stock items (starting client count, opening cash). Blank for flow items. |
| D–O | Monthly values for Month 1 through Month 12. Coloured rows hold inputs (often the same number repeated D–O, but free to vary month by month). White rows hold formulas. |
| P | Blank spacer (narrow). |
| Q | Year 1 column — `=SUM(D<row>:O<row>)` for flow items, `=AVERAGE(D<row>:O<row>)` for rates, or `=O<row>` for closing-stock items. |

Row 1: title (`"<Business> — Financial Forecast — <YYYY-MM-DD>"`). Row 2: subtitle. Row 4: column headers (`C="Opening"`, `D="Month 1"` … `O="Month 12"`, `Q="Yr 1"`), bold.

Freeze panes at `D5` so the label column and month headers stay visible.

#### Block sequence (top to bottom)

Adapt to the business — remove blocks that don't apply (e.g. token-usage block is only for AI products calling LLMs), and add rows within a block where needed.

**1. Number of clients (with sales funnel feeding additions)**

The block starts with a small **sales funnel** (2–4 stages) that drives *Additions*, then the standard opening/additions/losses/closing rows. Top stage is a coloured volume row; every step down is a coloured conversion rate row + a white `prev stage × rate` calculation row. All cells are monthly so each month can be tuned independently. If the person runs multiple parallel acquisition channels, collapse the top-of-funnel into one row labelled `Top-of-funnel volume (compound — <channel list>)` and treat downstream conversion rates as blended.

*Funnel sub-block (example shape, outbound B2B):*
- *Outbound messages sent* (coloured) — top-of-funnel monthly volume
- *Reply rate* (coloured) — % per month
- *Replies* (white) — `=Outbound × Reply rate`
- *Reply → discovery rate* (coloured) — % per month
- *Discovery calls* (white) — `=Replies × Reply→discovery rate`
- *Discovery → paid rate* (coloured) — % per month
- *New paying clients* (white, bold) — `=Discovery calls × Discovery→paid rate` — this row feeds *Additions* below

Inbound example: *Website visits* → *Visit → trial rate* → *Trials* → *Trial → paid rate* → *New paying clients*.

*Client-count sub-block:*
- *Opening* (white) — M1: `=C<closing_row>` initial value `0` in C; M2+: `=<prev month closing>`
- *Additions* (white) — `=<New paying clients row from funnel sub-block>` (or coloured direct input if the funnel was skipped because the channel doesn't fit a funnel shape)
- *Losses* (white) — `=-ROUNDUP(<prev closing> * <churn this month>, 0)`
- *Churn rate* (coloured) — monthly churn percentage
- *Closing* (white, bold) — `=SUM(Opening:Losses)` in the same column

**2. Usage / volume metrics** *(if applicable)*
- *Units per client per period* (coloured) — e.g. MaU per client
- *Avg # clients in period* (white) — `=AVERAGE(Opening, Closing)` to smooth mid-month churn
- *Total units* (white, bold) — `=Units per client × Avg clients`

**3. Sub-usage** *(if AI/token-based — e.g. LLM calls)*
- *Questions per user* (coloured)
- *Tokens per question* (coloured)
- *Tokens per user* (white) — `=Questions × Tokens/question`
- *Tokens per month* (white, bold) — `=Tokens per user × Total units`

**4. Revenue**
- *Price per smallest unit* (coloured) — e.g. `$ per token`, or `£ per client per month` for subscription
- *Revenue per intermediate unit* (white) — e.g. `$ per user = $/token × tokens/user`
- *Revenue per client* (white) — derive up the chain
- *Total revenue* (white, bold)
- *Annual runrate* (white) — `=Total revenue × 12` for the current month

**5. Cost of Goods Sold (COGS)**
One block, with up to four sub-blocks each carrying its own subtotal (plus a fifth, *Professional services*, only if applicable). Use sub-block header rows in bold (no fill).

*5a. Fixed costs of delivery*
- One coloured row per always-on fee (e.g. *Vercel Pro (base)*, *Supabase Pro (base)*, *Sentry*, *Render web service base*, *Resend base tier*). Hold flat unless the plan is being explicitly upgraded.
- *Subtotal: Fixed costs of delivery* (white, bold)

*5b. Variable costs of delivery*
- For each line: one coloured rate row (e.g. *Cost per token (GPT-4o)*, *S3 storage £/GB/month*, *Lambda £/million invocations*, *Bandwidth £/GB egress*, *Payment processing rate*, *Materials per unit*, *Logistics per delivery*) + one white `rate × driver` calculation row referencing a volume driver already in the model (total tokens, total transactions, total stored GB, closing clients, etc.).
- For hybrid PaaS services, the metered/overage portion lives here (the base sits in 5a).
- Cells should visibly grow month-over-month — if they're flat, the line probably belongs in 5a.
- *Subtotal: Variable costs of delivery* (white, bold)

*5c. Customer support* *(skip the sub-block if empty at early stage)*
- One white row per support role = `support % × monthly salary` (referencing Employment block 7)
- Coloured rows for any support-specific tooling (e.g. *Intercom*, *Zendesk*)
- *Subtotal: Customer support* (white, bold)

*5d. Development & maintenance*
- One white row per developer role = `maintenance % × monthly salary` (referencing Employment block 7)
- *Subtotal: Development & maintenance* (white, bold)

*5e. Professional services* *(only include if the business has a services revenue line; skip entirely otherwise)*
- White rows for fractional implementation / services-delivery salaries; coloured rows for travel, services-specific tooling
- *Subtotal: Professional services* (white, bold)

*Total COGS* (white, bold) — `=SUM` of the sub-block subtotals that were used.

**6. Gross profit & margin**
- *Gross profit* (white, bold) — `=Total revenue − Total COGS`
- *Gross margin* (white) — `=Gross profit / Total revenue`, formatted as percentage

**7. Employment costs (definition block)**
Three sub-blocks, headcount → salaries → allocations:
- **Headcount rows** — one coloured row per planned role (e.g. *CEO*, *CTO*, *Engineer*, *SDR*). Cells contain `1` in months when the person is on payroll, blank/`0` otherwise. This lets the user shift hire timings by editing cells directly.
- **Salary rows** — one row per role, mirroring the headcount block above. Annual salary in column B (coloured). Monthly cells (white): `=$B$<row>/12 * <headcount cell same column, headcount row>`.
- **Allocation rows** — one row per role. Two coloured cells (`COGS-maintenance %`, `COGS-support %`) plus a calculated `Non-COGS %` cell (`=1 − COGS-maintenance % − COGS-support %`) and a `Sum` check cell (`=COGS-maint + COGS-support + Non-COGS`, should equal 100%). Place these contiguous cells either in columns B–E or in a dedicated allocation zone to the right of the year column (e.g. S–V).
- *Total salaries* (white, bold) — `=SUM` of the monthly salary calc rows.
- *Employer NIC* (white) — B = NIC rate (coloured, e.g. `6.5%`); monthly = `=$B$<row> * Total salaries`. Use the relevant national formula (UK NIC, Jersey SS) — explain it once.
- *Employment expenses* (white) — B = rate (coloured, e.g. `5%`); monthly = `=$B$<row> * Total salaries`.
- *Employment benefits (e.g. health insurance)* (white) — B = `£/employee/month` (coloured); monthly = `=$B$<row> * SUM(<all headcount cells in this column>)`.
- *Total employment costs (memo)* (white, bold) — sum of the four lines above. **This total is informational** — it does not subtract into EBITDA directly; the allocations into COGS (block 5) and OpEx (block 8) do the work.

**8. Operating expenses (OpEx — flat itemised block, including all overheads)**
One block. No sub-categorisation. Salary-derived rows are white (formulas referencing the Employment block); overhead rows are coloured (direct assumption inputs — there is no separate Overheads block).

Rows, in this order:

- One white row per role: *Non-COGS salary — [Role]* = `(1 − COGS-maint % − COGS-support %) × monthly salary` (references the salary row in Employment block 7 and the allocation row's calculated Non-COGS % cell).
- *Employer SS / NIC* (white) — references the SS row in Employment block 7.
- *Employment expenses & benefits* (white) — references the expenses row in Employment block 7.
- One **coloured assumption row** per overhead line — direct input, no references. Include (do not lump):
  - *Office* (coworking, hot-desking, full lease — whichever applies)
  - One row per *software subscription* (Google Workspace, GitHub, Linear, Figma, Slack, Notion, ChatGPT, CRM, etc.)
  - *Accounting* (retainer)
  - *Payroll provider* (e.g. Payroll Plus)
  - *Legal*
  - *Insurance — directors & officers*
  - *Insurance — employers' liability*
  - *Insurance — public liability*
  - *Insurance — professional indemnity*
  - *Advertising / marketing spend*
  - *Other* — anything specific to the business (RTK GPS, SIMs, vehicle, etc.)
- *Total OpEx* (white, bold, top-bordered across A–Q) — `=SUM` of all rows above.

*Allocation check row* (white) — `=Total Employment − (allocations into COGS from roles + non-COGS salary rows in OpEx + SS / NIC row in OpEx + employment expenses row in OpEx)`. Should equal zero. If not, an Employment-derived reference is missing — surface as a red value. Overhead rows need no check (they live in only one place).

**9. EBITDA**
- *EBITDA* (white, bold) — `=Gross profit − Total OpEx` for each month and Yr 1.
- *EBITDA margin* (white) — `=EBITDA / Total revenue`, percentage format.

**10. Capex (one-off, below EBITDA)**
- One coloured row per one-off purchase (e.g. *Scanner purchase*, *Server*), values placed in the month of spend
- *Total capex* (white, bold)

**11. Key metrics** *(white, at the very bottom)*
A small summary block — one row per metric, label in column A, formula in column B:
- *Year 1 total revenue* — `=Q<revenue_row>`
- *Year 1 total COGS* — `=Q<total_cogs_row>`
- *Year 1 gross profit* — `=Q<gross_profit_row>`
- *Year 1 OpEx* — `=Q<total_opex_row>`
- *Year 1 EBITDA* — `=Q<ebitda_row>`
- *Closing clients (M12)* — `=O<closing_clients_row>`
- *Gross margin (M12)* — `=O<gross_margin_row>`
- *EBITDA margin (M12)* — `=O<ebitda_margin_row>`
- *Month of first EBITDA-positive* — `=IFERROR(MATCH(TRUE, INDEX(D<ebitda>:O<ebitda>>0,0), 0), "Not in Yr 1")`
- *Peak monthly EBITDA loss* — `=-MIN(D<ebitda>:O<ebitda>)` — informational only, do NOT label this as "burn" or compute runway from it.

**12. KEY** *(very bottom)*
Two small rows so anyone opening the file knows the colour convention:
- One coloured cell labelled *Assumption*.
- One white cell labelled *Calculated*.

#### Build-script conventions

- Use `openpyxl.styles.PatternFill(start_color="FFF2CC", end_color="FFF2CC", fill_type="solid")` for every assumption cell. Apply the fill **per cell**, not per row — only the cells that actually hold an assumption value get the colour. Don't colour the label cell in column A, the spacer column P, or empty cells.
- `Font(bold=True)` for the title, the month-header row, every block-header row, and every total/subtotal row.
- For every total/subtotal row, apply a thin black top border across **every column from A to Q** (not just the cells with values). Use `openpyxl.styles.Border(top=Side(style="thin", color="000000"))`, merging with any existing border sides if needed. This visually closes off each block.
- Number formats: money `"£#,##0;[Red]-£#,##0"` (or `$` for token-cost rows), percentages `"0.0%"`, counts `"#,##0"`. For very small unit costs (e.g. `$0.00002 per token`) use `"$0.000000"` or scientific notation so the value remains visible.
- Freeze panes at `D5`. Set column widths approximately: A=36, B=10, C=12, D–O=12, P=2, Q=14.
- Use direct cell references in formulas (e.g. `=D11*D14`, `=$B$48/12*D42`). No defined names.

### 10. Honest read and flag the assumptions

After the table, give a short honest read:

- Which variables are carrying the most weight in the model (the ones that, if wrong, change the EBITDA picture most dramatically) — call out the specific variable names
- Where the plan looks optimistic relative to what's evidenced
- Whether the business model becomes profitable within the year, and what the key inflection points are ("EBITDA goes positive in month 9 — that's contingent on hitting 20 clients by month 6. What would need to be true for that?"). Do not extrapolate to cash runway or fundraising sizing — that's out of scope for this model.
- The single most important assumption to go test in the next 30 days

## Output: save the model

The only output is `financial-forecast.xlsx` in the current working directory, built as described in step 9. It contains everything: inputs at the top (coloured), the P&L in the middle (white, formulas), and the key metrics at the bottom (white, formulas). Do not produce a markdown companion file — the xlsx is the single source of truth.

Tell the person: "I've saved the model as `financial-forecast.xlsx`. The coloured cells at the top are your inputs — change any of those values and the P&L and metrics underneath update automatically. The white cells are formulas, so don't edit them directly. This is a living document, not a one-time exercise."

## Common failure modes to push back on

- **The hockey stick.** Months 1–3 flat, then exponential from month 4 with no explanation of what changes. Push: "What specifically happens in month 4 that unlocks that growth? A product launch? A hire? A partnership?" If there's no clear inflection driver, flatten the curve.

- **Zero churn.** Nobody models churn because it's depressing. Push: "What happens when a client decides this isn't working for them, or their budget gets cut? Even 2–3% monthly churn has a real compounding effect on your closing client count. Let's put it in." 

- **Forgetting the hire lag.** "We'll hire an engineer in month 6" but engineering work appears in the model from month 1. Push: "Who's building this in months 1–5? Is that founder time, and if so, is that capacity realistic alongside the rest of what you're doing?"

- **Ignoring employer costs.** Gross salary ≠ cost to the company. Always add NIC, pension, and on-costs. A team of 3 at £40k each costs closer to £135k/year all-in, not £120k.

- **Revenue in month 1.** Unless they have a signed contract, month 1 revenue is almost always zero or a single small pilot. Push: "Have you signed a contract, or is month 1 revenue a hope? If it's a hope, the model should show zero and the first client in month 2 or 3."

- **Marketing magic.** "We'll spend £1,000/month on ads and acquire 10 clients per month" implying a £100 CAC for a B2B product typically sold for £1,000/month. Check the numbers against the CAC budget from the Lean Canvas. If it doesn't clear the 3:1 LTV:CAC bar, say so.

## A note on honesty

A financial model that looks great is worthless if it's built on optimistic assumptions nobody has tested. The value of this model is proportional to how honest the inputs are. The [A] tags and named variables exist to make that honesty visible: every assumption is one editable line in the Variables block, ready to be challenged or replaced as evidence comes in.

The best sentence you can say in this skill: *"That's a guess — let's put it in and label it clearly. The model is only as useful as the assumptions underneath it, and at least now you know which number to go test first."*
