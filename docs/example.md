# A worked example

One idea, from the first sentence to a finished skill. The brief in step 1 comes from a real run in Codex, shortened. Steps 2 to 7 show what to say and what to expect, not a recorded run.

## 1. Idea

**You say:**

> Capture this idea: a skill that turns my meeting notes into a follow-up email.

**You get** `ideas/2026-12-meeting-follow-up-email/brief.md`:

```markdown
---
title: Meeting follow-up email
step: idea
route: undecided
created: 2026-12-26
---
# Meeting follow-up email

## The idea in one sentence
A skill that turns meeting notes into a follow-up email draft.

## Problem it solves
Writing a follow-up from raw notes takes time and can leave out a decision
or an agreed next step.

## What "done" looks like
Given meeting notes, the skill returns a subject and a concise draft with the
decisions and next steps. It flags gaps to resolve before sending.

## First guess at size
Skill. A repeatable writing task with a clear input and output.

## Open questions
- Which meeting types and audiences should it cover first?
- What formats do the notes usually come in?
- What should it do when an agreed commitment is unclear?
```

## 2. Grill

**You say:** "Grill me on this idea."

**What happens:** the agent asks numbered questions, each with a recommended answer. Reply "yes" to accept one, or correct it. Your answers go into `brief.md`, and each decision into `decisions.md`.

## 3. Size

**You say:** "Size this idea."

**What happens:** the agent looks for something ready that already does this, then recommends a route. A repeated writing task like this one would usually be a **skill**. You confirm or change it.

## 4. Map

**Skipped here.** The idea is small and clear. Size recommends Map when several systems, people or open questions are involved.

## 5. Specs

**You say:** "Write the specs and blueprint for this idea."

**What happens:** you get `spec.md` (what and why) and `blueprint.md` (how). A requirement and its proof look like this:

| Criterion | Proven by |
| --- | --- |
| Every action in the notes appears in the email with its owner | Test with three sample notes |
| The email is never sent without approval | Run record |
| The tone sounds like me | User |

**You approve,** or ask for changes. Nothing is built before that.

## 6. Build

**You say:** "Build this idea from the approved specs."

**What happens:** the agent first tries the sample notes without a new skill. If the results are already good enough, it tells you to stop there. If not, it builds the skill to fix what failed and records the proof in `build-log.md`.

## 7. Polish

**You say,** after using it a few times: "Polish this skill with evals. It keeps missing deadlines."

**What happens:** your complaint becomes a test. The agent suggests improvements, applies the ones you pick, and shows the results before and after.

## Coming back later

In the same folder, say "Continue my idea with the next Idea Build step". The agent reads the notes and picks up at the right step, even if you started in a different agent.
