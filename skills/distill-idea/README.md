# distill-idea

A Claude skill that turns a fuzzy startup idea into a sharp, customer-grounded **Value Proposition Canvas**.

The detail of how the skill works lives in [`SKILL.md`](./SKILL.md). This file is about how to use it.

## How you interact with it

It's a conversation, not a form. The skill plays the role of a Socratic coach: one short question at a time, hard pushback on vague or solution-led answers, and no moving on until each answer is concrete enough to be useful. Expect to be grilled — that's the point. A canvas filled with comfortable, untested answers is worse than no canvas at all.

You don't need to know any of the framework vocabulary going in. You'll be asked plain questions; the skill names the concepts only after you've described them in your own words.

## What you bring

Just the idea, in a sentence or two. That's it. The skill will draw out the rest. If you've already talked to potential customers, even better — that evidence gets marked as such; everything else gets marked as an assumption to test later.

## What you leave with

A completed **Value Proposition Canvas** — the two-sided tool from *Testing Business Ideas* (Bland & Osterwalder) / Strategyzer:

- **Customer profile** — the person you're serving, described in three parts:
  - **Jobs** — what they're trying to get done (functional, social, emotional, and the supporting jobs around them).
  - **Pains** — what frustrates, costs, or worries them while doing those jobs.
  - **Gains** — the outcomes they actively want, from baseline expectations through to delighters.

- **Value map** — your offer, described as the mirror of the customer profile:
  - **Products & services** — what you're actually putting in front of them.
  - **Pain relievers** — how your offer specifically removes or reduces each pain.
  - **Gain creators** — how your offer specifically produces each wanted gain.

A good canvas makes the *fit* (or lack of it) between the two halves visible at a glance: every reliever should map to a real pain, every creator to a real gain, and any pain or gain your offer doesn't address should be honestly left blank rather than papered over.

Alongside the canvas, you'll get a one-paragraph honest read — what's strong, what's a guess, and the single riskiest assumption to go and verify with a real customer next.

## Output

The canvas is rendered visually at the end of the session (value map on the left, customer profile on the right), with assumed items marked distinctly from evidenced ones. By default it lives in the conversation only — no file artefact is written to the working directory. If you want a persistent copy, just ask Claude to save it (e.g. "save this as `value-proposition-canvas.md`") and it'll write the canvas out as a markdown file you can re-open later or feed into the next skill.

## What comes next

This skill is the *first* stage of distilling an idea. Once the canvas exists, the natural follow-ups are `pressure-test-business` (does this actually work as a business model?) and `map-assumptions` (which of the guesses on the canvas is riskiest, and what should you test first?).
