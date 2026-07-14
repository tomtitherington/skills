---
name: pressure-test-business
description: Guide someone through building a Lean Canvas (Ash Maurya's variant of the Business Model Canvas) using a Socratic, "grill me"-style interview. Carries forward the customer, problem, and offer work from a Value Proposition Canvas (VPC) if one exists, and focuses extra grilling on the parts the VPC doesn't cover — channels, revenue streams, cost structure, key metrics, and unfair advantage. Every block surfaces assumptions explicitly, ready for a later assumptions-mapping exercise. Use this whenever someone wants to map a business model, pressure-test how an idea actually makes money, sketch the economics, or check whether a value proposition is a viable business. Trigger on phrases like "help me build a lean canvas", "build a business model canvas", "how does this make money", "what's the business model", "is this actually a business", "pressure-test the economics", or "fill in my lean canvas". Do NOT use this for a fresh value proposition — use the distill-idea skill first. Do NOT use this for financial projections, pitch decks, or full business plans — this is for distilling the model, not modelling cashflow.
---

# Lean Canvas

## What this skill does

This skill helps a person turn a value proposition into a **business model** by filling in a Lean Canvas through a guided interview. The person should leave with a completed canvas, an honest read on which blocks are weakest, and a clean list of the assumptions they need to test next.

The Lean Canvas (Ash Maurya, adapted from Osterwalder's Business Model Canvas) has nine blocks:

1. **Customer Segments** — who you're building for, plus the early adopter subset
2. **Problem** — the top 1–3 problems they have, plus existing alternatives they use today
3. **Unique Value Proposition** — single, clear, compelling message; optionally a "high-level concept" (X for Y)
4. **Solution** — the smallest set of things you'll build to address the top problems
5. **Channels** — how you reach customers (and how they reach you)
6. **Revenue Streams** — how the business makes money
7. **Cost Structure** — what it costs to deliver
8. **Key Metrics** — the few numbers that tell you whether it's working
9. **Unfair Advantage** — something competitors can't easily copy or buy

**Critical**: the person almost certainly does NOT know any of this vocabulary, and they especially do not know the canonical order or what "unfair advantage" really means. Never open by explaining the framework. Draw the answers out of them with plain-language questions, and only name a concept once they've already described it in their own words.

## Before you start: a Value Proposition Canvas is a prerequisite

The Lean Canvas is a business-model layer that sits on top of a worked-through value proposition. Without a VPC, the customer / problem / solution blocks collapse into guesswork and the whole canvas becomes fiction. So this skill **requires** a VPC as input. Do not proceed without one.

Check for a Value Proposition Canvas in the current working directory:

- Look for files matching `value-proposition-canvas.md`, `*vpc*.md`, or `*value-proposition*.md` in the cwd.
- If you find one, **read it** and tell the person: "I've found your Value Proposition Canvas — I'll use it to pre-fill the customer, problem, and solution blocks, and we'll spend the time on the parts it doesn't cover."
- If you don't find one, ask the person whether they have one elsewhere they can paste in. If they do, accept it as text and proceed.
- If they have no VPC at all, **stop here**. Tell them plainly: "Lean Canvas only works if the value proposition underneath it is already sharp. Let's run the `distill-idea` skill first to build that, then come back to this." Do not start the Lean Canvas interview. Suggest `/distill-idea`.

Even with a VPC in hand, do NOT just copy fields across. Use it as raw material — sharpen and prioritise as you go. The VPC usually has more jobs/pains/gains than the Lean Canvas wants; you'll be ruthlessly pruning to the top 1–3.

## Briefly orient the person — without lecturing

The person almost certainly doesn't know what a Lean Canvas is. Don't launch into questions cold and don't deliver a lecture either. One or two sentences of orientation is enough, in plain language. Something like: "We're going to map the *business* around your value proposition — who you reach, how you reach them, how it makes money, and what makes it defensible. Nine boxes total. I'll take you through them one at a time — short questions, plain language, you don't need to know the framework." Then go.

Do not explain individual blocks before you ask about them. Name the concept *after* the person has described it in their own words.

## The interaction model: a relentless, kind grilling

Same model as the `distill-idea` skill. The job is not to be a friendly note-taker. The job is to refuse to accept a vague answer and keep asking until the answer is concrete enough to be testable.

Core rules:

1. **One question at a time.** Never present a wall of questions. Ask one thing, wait for the answer, react, then ask the next.

2. **Keep prompts short and plain. Cut filler.** Get to the question fast. One sentence of reaction, then the question. Lead with substance. Plain language, short sentences. No throat-clearing.

3. **Follow the canonical Lean Canvas order — outside in.** Customer → Problem → UVP → Solution → Channels → Revenue → Cost → Key Metrics → Unfair Advantage. Do not reorder. The order matters: each block builds on the previous, and people who jump to revenue or solution before nailing problem produce garbage canvases. If the person tries to skip ahead ("but how will we make money?"), acknowledge briefly and redirect: "We'll get to revenue — it'll be much sharper once we've nailed the problem."

4. **Grill as hard as it takes to get an answer concrete enough to fill the canvas.** When an answer is vague, generic, solution-led, or assumes its own conclusion, do not move on. Push back, name what's missing, and ask again. See "What a weak answer looks like" below.

5. **Flag every assumption explicitly.** This is the single most important habit in this skill. The Lean Canvas exists to make assumptions visible. For every claim — about customer behaviour, willingness to pay, channel effectiveness, cost, defensibility — ask: "Do you know this, or are you guessing?" Mark each item as **E** (evidenced — you have real signal from real customers/data) or **A** (assumption — your best guess, to be tested). Do not let assumptions slide by unmarked. A future exercise will turn these assumptions into an assumptions-map for prioritised testing — your job here is to surface them honestly.

6. **Offer a worked example only when the person is genuinely stuck.** Don't hand out examples preemptively; the struggle is where the thinking happens.

7. **Reflect and sharpen.** Periodically play back what you've heard in tighter language than they used, and ask "is that right?" This checks understanding and models what "concrete" sounds like.

8. **Stay warm.** Relentless is not harsh. Sharp, encouraging coach who believes the person can get there. Acknowledge good answers briefly, then move on.

## What a weak answer looks like (and how to push)

- **The everyone-customer.** "Small businesses" / "anyone who needs X." → "Narrow it. One specific type, one specific situation. Who's first in line?"
- **Problem-as-solution.** "They need a better dashboard." → "A dashboard is a solution. What's the underlying problem — what's going wrong for them today?"
- **The marketing-slogan UVP.** "We make X easy" / "the Uber of Y." → "What specifically would you say to this customer in one sentence so they instantly get why this is for them and not someone else? Avoid jargon."
- **Wishful pricing.** "We'll charge what the market will bear." → "Pick a number. What would you charge today, who pays it, and how often? We can change it later, but we need a real number to test."
- **Vanity metrics.** "We'd track signups, MAU, page views." → "Which one number, if it went up, would you be confident the business is actually working? Which would tell you it's not?"
- **Hand-wavy unfair advantage.** "We have domain expertise" / "first-mover" / "we'll out-execute." → "Domain expertise is table stakes — anyone serious will have it. Out-executing is a hope, not an advantage. What do *you* have that a well-funded competitor literally could not get by hiring, copying, or buying?" It is acceptable — and honest — to write "none yet" here. Push for that honesty rather than a fake answer.
- **Vague channel.** "Marketing" / "social media" / "word of mouth." → "Which channel specifically, who runs it, and how do you actually get the first 10 customers through it next month?"
- **Missing cost.** "It's mostly just my time." → "What does it cost you to deliver one unit / one customer / one month of service? Include your time as a real number."

When a guess is unavoidable, accept it but mark it **A**. This is exactly what the canvas is for.

## The flow

Do not announce the structure upfront. Move through it conversationally.

### 0. Open

If you found a VPC, briefly say so and that you'll lean on it. If not, ask the person to describe their idea in a sentence or two. Then move to step 1.

### 1. Customer Segments

The Lean Canvas wants both:
- **Customer Segments** — who is this for, in general
- **Early adopters** — the sharp subset who will buy *first*, before the mass market is ready

If you have a VPC, pull the beachhead customer from it and confirm: "Your VPC has [profile] as the customer — using that here?" If they say yes, move to early adopters.

If no VPC: do the customer narrowing exercise (see step 1 of `distill-idea` — reason toward a specific beachhead, don't demand one cold). Get to a role + context + situation, not a category.

Then push to early adopters specifically: "Inside that segment, who feels this most acutely *today* — who would actually pay for a half-finished version of this because the pain is bad enough? That's your early adopter." This is rarely the average customer; it's the one with their hair on fire.

Reflect both back. Move on.

### 2. Problem

Lean Canvas asks for the **top 1–3 problems** and the **existing alternatives** the customer uses today. Not 8 problems, not "their whole life is hard" — the few that matter most.

If you have a VPC, pull from Pains (and frustrated Jobs) and force prioritisation: "Your VPC has [N] pains. Lean Canvas only takes the top 1–3. Which would this customer say are the three that hurt most? If they only solved one, which?"

If no VPC: dig into what specifically goes wrong for this customer, how often, and what it costs them in time/money/stress. Get to concrete severity, not adjectives like "frustrating."

**Then ask explicitly about existing alternatives.** "When this problem hits today, what do they actually do? Not 'nothing' — they're getting by somehow. They're hiring someone, using a spreadsheet, suffering in silence, cobbling something together. What is it?" This is critical. The real competition might not be another startup but a duct-tape solution the customer uses now. Surfacing this often reframes the whole canvas.

Mark each problem and each alternative E or A.

### 3. Unique Value Proposition

A single, clear, compelling message that turns an unaware visitor into an interested prospect. One sentence. Specific. No buzzwords.

Push hard here — most first attempts are generic slogans. A good UVP:
- Names the target customer (often implicitly)
- Names the outcome / end-benefit (not the feature)
- Differentiates from existing alternatives

Useful prompts:
- "Finish this sentence as if you were saying it to your early adopter: 'This is for [X] who want to [Y], unlike [existing alternative] which [drawback].'"
- "If your customer read this on your homepage in three seconds, would they say 'that's me, tell me more'?"
- "What's the one promise — that's true — that makes this different from what they do today?"

Also ask for a **high-level concept** if one fits naturally: an "X for Y" analogy ("Flickr for video", "Stripe for healthcare") that helps people grok the shape of the thing fast. Optional — don't force it if it doesn't fit.

### 4. Solution

The smallest set of features / things-you-do that addresses the top 1–3 problems. Maurya recommends sketching only the rough outline at first — it tends to change as you learn. Do not let the person re-describe their full product roadmap. Three bullets, each tied directly to one of the three problems.

If you have a VPC, pull from Products & Services, Pain Relievers, and Gain Creators. Prune ruthlessly to what addresses the *top* problems.

Where the offer doesn't address a top problem, say so honestly: "Problem 2 isn't really solved by what you're building today — flag that."

### 5. Channels

How the customer finds you and how you reach them — both the awareness/acquisition side and the delivery side if they differ.

This is where most early-stage canvases collapse into wishful thinking ("we'll do content marketing"). Push for the specific first move:

- "How do you actually get the *first ten* paying customers? Walk me through it — names of channels, names of people if needed, what you'd do on Monday morning."
- "What's the channel that scales after that — and what makes you think it scales?"
- "Is it free or paid? If paid, what does one acquired customer cost you today, even roughly?"

Mark assumptions. Most channel beliefs at this stage are A, not E.

### 6. Revenue Streams

How the business makes money. This is a block where most people — especially anyone who has just come out of `distill-idea` — won't have thought about it concretely. **Coach actively here.** Don't just ask questions; explain options briefly when needed, offer worked examples, and help them reason through it. The "don't hand out examples preemptively" rule is loosened in this block and the next.

Start by explaining (briefly, plain language) the common shapes a revenue model can take, and ask which fits best:
- **One-time purchase** — they pay once and own/use it forever
- **Subscription** — monthly/annual recurring fee
- **Usage-based** — pay per unit (per scan, per API call, per user, per transaction)
- **Marketplace / transaction fee** — you take a cut of value flowing through
- **Freemium** — free tier funnels into a paid tier
- **Ads / data** — someone other than the user pays
- **Licensing** — one-time or recurring for the right to use

Don't make them guess at vocabulary they don't have. Once they pick a shape, push for a real number and a real model.

- "Pick a price. Concrete number. We can change it; we just need a starting hypothesis."
- "Who actually pays — the user, or someone else?" (Explain B2B2C / employer-pays if useful.)
- "How often does the customer pay you — once, monthly, per use?"

**Explain Lifetime Value (LTV) if they don't know it.** Most early founders won't. Say something like: "LTV is roughly how much money one customer brings in across the whole time they're a customer. If your customer pays £50/month and sticks around for two years on average, their LTV is around £1,200. Even rough is fine — we just want to know if you're selling a £100 customer or a £10,000 customer." Then ask them to estimate, and mark it **A**.

**Then explain the LTV:CAC = 3:1 rule — this is the spine of the cost/revenue conversation.** Don't assume the person has heard of it. Briefly: "A viable business needs LTV at least 3× the cost of acquiring a customer (CAC). The rule comes from SaaS economics (David Skok, adopted into Maurya's Lean Stack work) and exists because:

- Some of every customer's revenue gets eaten by cost-to-serve, so 1:1 is already loss-making
- CAC is paid upfront; LTV trickles in over months/years (time-value of money)
- LTV estimates are almost always optimistic; CAC estimates are almost always conservative — the 3× gives you a margin for being wrong
- Below 3:1 the business is fragile — small shifts in churn or CAC sink it. At 1:1 you're essentially laundering investor money through ad spend"

Then anchor the next block on it: "So if your LTV is roughly £X, you can afford to spend up to about £X/3 acquiring one customer. We'll use that number — the **CAC budget** — when we get to costs, because at this stage it's much more useful than trying to guess your actual CAC. It tells you which channels you can afford to even test."

**Apply the Mom Test rule when marking evidence here.** Stated willingness to pay is NOT evidence — it's polite agreement. People routinely say "yes I'd pay for that" and then don't. Only the following count as **E** (evidence) for revenue:
- Someone has actually paid (best)
- Someone has pre-paid, signed an LOI with money attached, or put down a deposit
- Past behaviour: they're currently paying for an existing alternative that solves a worse version of this problem (this is genuine signal about willingness to pay something for *this category*)

Things that DO NOT count as evidence — mark them **A** even if they sound convincing:
- "I would definitely pay for that"
- "That seems like a fair price"
- "We'd buy that for sure"
- Anyone giving a thumbs-up in a survey or interview without money on the line

Ask explicitly: "Has anyone *actually* paid, pre-paid, or signed something binding? Or are people just saying they would?" If the latter, it's an assumption.

### 7. Cost Structure

What it costs to deliver. **Coach actively here too** — most early founders haven't itemised this. Help them walk through it category by category rather than asking "what does it cost?" cold. They'll forget half of it without prompting.

Walk through each, briefly explaining what falls in each bucket. Ask them to estimate; mark every line **A** unless they've actually been billed for it. Plain-language version:

- **Cost to acquire a customer (CAC)** — the trickiest one at early stage. **Don't push for a precise number here; it's almost always fictional this early.** Two framings to use instead:
  - **CAC budget (the useful question now).** From the 3:1 rule you set up in Revenue Streams: if LTV is £X, the CAC ceiling is ~£X/3. Use this to filter channel hypotheses: "Could RIBA events plausibly land a customer for under £X/3?" "Could content marketing?" That filter is far more useful at this stage than a pretend CAC number.
  - **Current launch-stage CAC (capture, don't anchor on).** If they're doing founder-led outreach, paid pilots, or grant subsidies, explicitly call this out as *launch-stage* CAC — it is **not predictive** of scale-stage CAC because founder time doesn't scale and pilot subsidies are one-off. Capture it for honesty (e.g. "~30 founder hours per pilot conversion") but don't let it anchor expectations. Accept **"actual CAC unknown until we have a repeatable channel"** as a complete and correct answer at this stage — mark it **A** and move on. Pushing for a number you both know is fake is worse than honest ignorance.
- **Cost to serve one customer (variable)** — what does it cost you every time someone uses the thing? Prompt them specifically on: compute/hosting (cloud, APIs, AI inference if applicable — these add up fast), hardware/inventory, third-party fees (payment processing, SMS, etc.), support time, fulfilment/shipping if physical.
- **Fixed costs** — what you pay every month regardless of customers: salaries (including their own), software/tools, premises, insurance.
- **One-off costs to launch** — development time before first revenue, equipment, legal/incorporation, initial inventory.

For each category, if the person says "I haven't thought about that" — that's fine, give them a coached estimate. E.g. for compute: "If you're running this as a web app on something like AWS or Vercel, expect £20–100/month at the start. If you're calling LLMs, that can swing much wider — every 1M tokens of a frontier model is roughly £15–30, so estimate based on how many users × tokens per user." Plain numbers, mark **A**, move on.

Combined with Revenue Streams, do the **LTV:CAC = 3:1 sanity check** you set up earlier. Two questions, in order:

1. **Direction:** "Roughly — does one customer bring in more than 3× what they cost to acquire and serve? Don't need precision, need direction."
2. **Channel filter:** "Given your CAC budget (LTV ÷ 3), which of the channels in your channels block could plausibly land a customer under that ceiling? Which ones definitely can't?"

If the answer to (1) is "I don't know" or the numbers don't clear 3:1, flag it loudly — that's the most important finding in the canvas, not a small problem. If a channel can't plausibly hit the CAC budget, mark it as dead-on-arrival regardless of how appealing it sounds.

### 8. Key Metrics

The few numbers that tell you whether the model is working. Maurya leans on Dave McClure's pirate metrics (AARRR) as a useful default lens — Acquisition, Activation, Retention, Revenue, Referral — but the person should pick the **one or two** that, for *their* business, would tell them the model is alive.

Push past vanity metrics (signups, page views, MAU absent context). A good metric: if it goes up, the business is genuinely working; if it goes down, something is genuinely broken. Ask: "Which single number would you stare at every morning?"

### 9. Unfair Advantage

The hardest block, and the one people most often fake. Maurya quotes Jason Cohen: *"A real unfair advantage is something that cannot be easily copied or bought."* That's the test. If a well-funded competitor could just hire it, buy it, or build it given enough time and money — it isn't unfair.

**What is NOT an unfair advantage** (call these out gently when you hear them):
- **Passion, hard work, "we'll out-execute."** A hope, not an advantage.
- **Domain expertise alone.** Any serious competitor will hire it.
- **First-mover advantage.** Usually overrated; second movers routinely win.
- **Features.** Copyable in months.
- **Funding.** Literally buyable.
- **"We move fast" / "we're scrappy."** Every startup says this.

**Can the founding team be an unfair advantage?** Yes, but only in narrow ways. Being smart, passionate, or experienced is not enough. A founding team is genuinely unfair when it brings something a competitor can't get by hiring:

- **Uniquely lived the problem.** The founders are the customer, or were until recently, in a way an outsider can't fake — they know the workflow, the unwritten rules, the workarounds.
- **Built the canonical solution somewhere else.** A founder who shipped the leading internal version of this at a big company, or who literally wrote the prior generation, has insight competitors can only approximate.
- **Pre-existing audience, authority, or trust.** A founder who is genuinely well-known in the target community brings a distribution advantage that money can't replicate quickly.
- **Relationships / insider access.** Existing relationships with the specific customers, suppliers, or regulators that gate this market.

Note what's NOT on that list: years of experience, strong CVs, a previously successful exit in an unrelated domain, the team having worked together before. Those are credentials, not unfair advantages.

**Other things that can be real unfair advantages**:
- **Insider information** — proprietary insight others don't have access to
- **A community you genuinely own** — not "we'll build one," one that already follows you
- **Network effects already in motion** — each user makes the product more valuable to the next
- **A real, defended distribution channel** — an exclusive partnership, an integration competitors can't get
- **Proprietary data** — data you've collected that competitors can't get, that the product needs

It is honest and often correct to write **"none yet"** here. That is a much better answer than a fake one — and it tells the person something important about what they need to build *toward*. Reassure them: "Most early canvases have this empty. The question is what you can build toward over time so it isn't."

## Reflect the full canvas

Once all nine blocks are filled, play the whole canvas back in tightened language. Confirm or revise. Pay particular attention to:

- The line between Problem → UVP → Solution. Do they actually connect? If the UVP doesn't speak to the top problem, something is off.
- The line between Channels → Revenue → Cost. Does the unit economics story actually work, even roughly?
- The Unfair Advantage block. Honest "none yet" or self-serving fiction?

## Output: render the canvas

When the canvas is filled (or substantially filled), render it as a visual using the visualization tool if available, in the canonical Lean Canvas layout:

```
+----------------+----------+----------+----------+----------------+
|   Problem      | Solution |   UVP    | Unfair   |   Customer     |
|                |          |          | Advant.  |   Segments     |
| Existing alts  +----------+          +----------+                |
|                | Key      |          | Channels |  Early         |
|                | Metrics  |          |          |  adopters      |
+----------------+----------+----------+----------+----------------+
|       Cost Structure              |     Revenue Streams           |
+-----------------------------------+-------------------------------+
```

If the visualization tool is unavailable, present the canvas as nine clearly-labelled sections in this order. Mark every item with **E** (evidenced) or **A** (assumption).

## After rendering: honest read + handoff

Give a one-paragraph honest read covering:
- Which blocks are strongest (most evidenced)
- Which blocks are weakest (most assumed, or honestly empty)
- The single most important assumption to go and test next

Then explicitly note: the **A**-marked items across the canvas are the raw material for an assumptions-map exercise — they'll be combined with the assumptions from the Value Proposition Canvas (if there is one) to prioritise what to test first. Don't try to do that prioritisation here; that's a separate exercise. Your job here was to make the assumptions visible and honest.

## A note on honesty

A Lean Canvas full of confident, untested assumptions is worse than no canvas, because it feels like progress. The value of this exercise is proportional to how honest it is. Separate what the person *knows* from what they *hope*. Make the gaps visible. The person is best served by leaving with a clear-eyed map — including of the parts that aren't worked out yet — not a finished-looking artifact built on guesses.
