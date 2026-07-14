# pressure-test-business

A Claude skill that turns a sharpened value proposition into a **Lean Canvas** — a one-page map of the _business_ around the idea, with every claim marked as either evidenced or assumed.

The detail of how the skill works lives in [`SKILL.md`](./SKILL.md). This file is about how to use it.

## How you interact with it

It's a conversation, not a form. Same Socratic coaching style as `distill-idea`: one short question at a time, hard pushback on vague or wishful answers, and no moving on until each block is concrete enough to be testable. Expect to be grilled — especially on revenue, costs, and unfair advantage, which are the blocks people most often fake.

You don't need to know the framework vocabulary going in. The skill names concepts only after you've described them in your own words. The two places it actively coaches rather than just questions are **Revenue Streams** (where it walks through pricing models and the LTV:CAC = 3:1 rule) and **Cost Structure** (where it itemises categories most people forget) — these are the blocks where most first-time founders genuinely need scaffolding, not interrogation.

## What you bring

**A Value Proposition Canvas is required.** The Lean Canvas sits on top of a worked-through value proposition — without one, the customer / problem / solution blocks collapse into guesswork. If the skill finds a `value-proposition-canvas.md` (or similar) in the working directory it'll pull from it; if not, you'll be asked to paste one in. If you have neither, the skill stops and points you at `distill-idea` first.

Beyond the VPC, just bring what you know. Anything you don't know becomes an assumption marked **A** — that's the point.

## What you leave with

A completed **Lean Canvas** (Ash Maurya's variant of Osterwalder's Business Model Canvas) — nine blocks covering the whole business model:

- **Customer Segments** — who it's for, plus the _early adopter_ subset whose hair is on fire today.
- **Problem** — the top 1–3 problems they have, plus the _existing alternatives_ they cope with now (often the real competition).
- **Unique Value Proposition** — a single sentence that turns an unaware visitor into an interested prospect.
- **Solution** — the smallest set of things you'll build, each tied to one of the top problems.
- **Channels** — how you actually get the first ten paying customers, and what scales after that.
- **Revenue Streams** — how the business makes money: pricing shape, real numbers, rough LTV.
- **Cost Structure** — what it costs to acquire, serve, and run: CAC budget, variable cost-to-serve, fixed costs, one-offs.
- **Key Metrics** — the one or two numbers that tell you the model is alive.
- **Unfair Advantage** — something a well-funded competitor literally couldn't copy, buy, or hire. _"None yet"_ is an honest and common answer.

Every item is tagged **E** (evidenced — real signal from real customers or data) or **A** (assumption — your best guess, to be tested). The honesty of that split is what makes the canvas useful.

## The three kinds of assumption you'll surface

Every assumption you mark **A** on the canvas falls into one of three categories — the same three lenses Bland & Osterwalder use in *Testing Business Ideas*. Knowing which kind an assumption is matters because each kind fails for a different reason and needs a different kind of test. The next skill, `map-assumptions`, sorts your assumptions into exactly these three buckets, so it's worth recognising them as they come up:

- **Desirability — do customers actually want this?** Lives mostly in the Customer Segments, Problem, UVP, and Channels blocks. Failure mode: you build something nobody cares about. Example assumption: *"residential architects find baseline-survey time a top-3 pain."*
- **Viability — does the business model make money?** Lives in Revenue Streams, Cost Structure, and the LTV:CAC sanity check that spans them. Failure mode: customers love it but the unit economics don't work. Example assumption: *"architects will pay £X per project for this, and we can acquire one for under £X/3."*
- **Feasibility — can we actually build and deliver this?** Lives partly in the Solution and Key Metrics blocks, and partly in things the Lean Canvas doesn't have explicit blocks for (key resources, key activities, key partners). Failure mode: the thing is wanted and would make money, but you can't build it, deliver it, or operate it reliably. Example assumption: *"a phone camera can capture a survey accurate enough that an architect would trust the output."*

The canvas doesn't sort assumptions into these three buckets for you — that's the job of `map-assumptions` — but the skill will name the category as it goes when it's useful, so you start recognising the shape.

## Output

The canvas is rendered visually at the end of the session in the canonical Lean Canvas layout (Problem / Solution / UVP / Unfair Advantage / Customer Segments across the top, Cost Structure and Revenue Streams across the bottom), with every item marked **E** or **A**. By default it lives in the conversation only — no file artefact is written to the working directory. If you want a persistent copy, just ask Claude to save it (e.g. "save this as `lean-canvas.md`") and it'll write the canvas out as a markdown file you can re-open later or feed into the next skill.

## What comes next

The **A**-marked items across this canvas, combined with the assumptions from the Value Proposition Canvas, are the raw material for `map-assumptions` — the exercise that prioritises _which_ of those assumptions is riskiest and should be tested first. After that, `financial-forecast` models the unit economics in a live spreadsheet.
