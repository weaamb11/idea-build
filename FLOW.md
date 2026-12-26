# The Idea Build flow (shared rules for every step)

Seven steps plus a side step, each a skill. Run one by typing its name (for example `/idea-build:grill`), or by asking with its trigger phrase (see each skill's description):

| Step | Skill | What it produces |
| --- | --- | --- |
| 1 | Idea | `brief.md` |
| 2 | Grill | sharper `brief.md`, `decisions.md`, glossary and decision records |
| 3 | Size | the route, written in `decisions.md` |
| 4 | Map | `scope-map.md` (or a Wayfinder map for big, foggy work) |
| 5 | Specs | `spec.md` (what and why) and `blueprint.md` (how, with a reuse, library or build choice per part) |
| 6 | Build | the thing itself, plus `build-log.md` |
| 7 | Polish | `polish.md`, evals, and improvements |
| Side | Audit | `audit.md` for any existing skill (outside or the user's own), then a hand-off to Specs, Polish or install |

## The idea folder

Every idea lives in its own folder so any agent can pick up where another stopped:

```
ideas/<yyyy-mm>-<short-slug>/
  brief.md        problem, who, how often, what done looks like, source, current step
  decisions.md    dated one-line decisions, newest last (every step appends)
  scope-map.md    destination, decisions so far, not yet specified, out of scope
  spec.md         what and why, acceptance criteria, test prompts
  blueprint.md    how: components, plan, tasks
  baseline/       test prompts run without the skill, before it was written (skill and plugin routes)
  build-log.md    what was built, where it lives, how it was checked
  polish.md       eval results, feedback, improvements made and pending
  audit.md        safety, pipeline placement, lessons, recommendation (Audit only)
  source/         read-only copy of an audited skill (Audit only)
```

`ideas/` sits in the current working folder. If the user names another place (a repo, a Drive folder), use that and say where.

`brief.md` starts with this front matter, and every step updates `step:`:

```
---
title: <plain name>
step: idea | grill | size | map | specs | build | polish | done | parked
route: undecided | adopt | just-do-it | skill | plugin | app
created: <YYYY-MM-DD>
---
```

## Finding the current idea

When a step starts without a named idea: look in `ideas/` for folders, pick the one whose `brief.md` was changed most recently and whose `step:` is not `done` or `parked`, and confirm it with the user in one line. If there are none, suggest running Idea first.

## Upstream skills (never copied, always the original)

This plugin calls the original skills by name so their updates flow through:

| Upstream skill | Plugin it comes from | Used in |
| --- | --- | --- |
| `grilling`, `domain-modeling` (what Grill with docs runs) | mattpocock-skills | Grill, Map |
| `wayfinder` (you type it, it can't be called for you) | mattpocock-skills | Map |
| `research`, `prototype`, `code-review`, `handoff`, `writing-for-agents` | mattpocock-skills | Grill, Map, Build, Polish |
| `to-spec`, `to-tickets`, `implement`, `retro` (you type them) | mattpocock-skills | Specs, Build, Polish (optional) |
| `writing-plans`, `subagent-driven-development`, `executing-plans`, `test-driven-development`, `writing-skills` | superpowers | Specs, Build |
| `skill-creator` | skill-creator | Build, Polish |
| `ponytail`, `ponytail-review`, `ponytail-audit`, `ponytail-debt` (optional, installed separately, not a dependency) | ponytail (DietrichGebert/ponytail) | Build, Polish |

Skills marked "you type them" are user-only by their author's design: a step may tell the user to run them, never try to run them itself.

Ponytail is optional: steps use it when available and apply its reuse ladder by hand when not. `ponytail-task-to-pr` pushes to GitHub, so a step may suggest it but never runs it.

If an upstream skill is missing, say which plugin to install (in Claude Code: `claude plugin install <plugin>@claude-plugins-official`; in other agents: `docs/other-agents.md` next to this file has the commands) and continue with the closest fallback, saying so.

## House rules

- One question round at a time; each question comes with a recommended answer the user can accept with "yes".
- Look facts up yourself (files, connectors, web, a research subagent); only decisions go to the user.
- Reuse before build: from Grill onward, note anything ready that already does part of the job. Size checks the whole idea (row 0 of the size gate). Specs decides reuse, library or build for each main part in the blueprint's reuse table, and the user approves it with the specs. Build follows the table, and stops to ask the user if a choice doesn't fit or a clearly better option appears. Small code-level reuse (the Ponytail ladder) stays automatic.
- Proof, not claims: every acceptance criterion says how it is proven: a script or test, the run's own record (what it actually did), a separate reviewer, or the user. "The builder says so" is never proof. Taste, tone and design go to the user, not to an invented score.
- Failed check: note four things in `build-log.md` (Build) or `polish.md` (Polish): expected, saw, what may change, already tried. If the same failure comes back twice, or after three rounds of fixes, stop and bring the user the options with a recommendation. On the app route, Superpowers' own round limits apply instead.
- No undo: actions that can't be undone (send, delete, pay, publish) are listed in the spec, and each one waits for the user's yes when the built thing runs. Where the agent supports it, block them with a permission or hook, not only an instruction.
- Planning steps (Idea to Specs) write only inside the idea folder. No building until Specs is approved.
- Quality first. Note expensive steps in `polish.md` for a later cost review.
- End every step with one line: what was written, and the next step's name.
- If Superpowers' `brainstorming` skill wants to start during steps 1 to 5, skip it: Grill and Specs cover that ground in this flow.
