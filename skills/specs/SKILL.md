---
name: specs
description: "Step 5 of Idea Build: write the spec (what and why, acceptance criteria, test prompts) and the blueprint (how: components, plan, tasks), get a cold review, then ask for approval before building. Use only when the user asks in words like \"write the specs and blueprint for this idea\", \"spec this feature for building\", or \"turn this scope into a spec\"."
---

# Specs (step 5 of 7): spec and blueprint

Turn the settled idea into two documents a builder (human or agent) could work from without this conversation. Shared rules: see FLOW below.

## Steps

1. Read `brief.md` (route), `decisions.md`, `scope-map.md` if present, glossary and decision records. If `route:` is `undecided`, run Size first.
2. Write `spec.md` from the template for the route:
   - skill: [references/skill-spec.md](references/skill-spec.md)
   - plugin: [references/plugin-spec.md](references/plugin-spec.md)
   - app: [references/app-spec.md](references/app-spec.md)
   Use the glossary's terms. Do not interview again: synthesize what is settled, and list anything unsettled under **Open questions**. Give every acceptance criterion its *Proven by*, and fill in the actions that can't be undone (or write "none").
3. Write `blueprint.md`:
   - skill or plugin: the component table, folder tree, frontmatter (name and description drafted for triggering), which upstream skills each component calls, and the eval cases (should trigger, should not trigger, expected output). Call the Skill tool for `writing-skills` (superpowers) and `writing-for-agents` (mattpocock-skills) and follow their guidance on writing skills.
   - app: call the Skill tool for `writing-plans` (superpowers) and save its plan as `blueprint.md` (or link to where it saved it). Include stack, data, interfaces, test seams and a task list in build order.
4. **Reuse, library or build, decided per part.** For each main part of the design, look up the options yourself: something that already exists (installed skills and plugins, the user's tools and connectors, an earlier idea), a library or tool, or building it. Use the same lookups as the Size reuse ladder (the session's skill list, any skill folders the user keeps, their connectors and tools, the official plugin marketplace, GitHub, package registries). Add this table to `blueprint.md`:

   | Part | Options (reuse / library or tool / build) | Benefit | Cost (effort) | Risk (upkeep, licence, lock-in, security) | Recommendation and why |
   | --- | --- | --- | --- | --- | --- |

   Name the real candidates in the options column, not just the three kinds. Every recommendation gives its reason. For a small skill with nothing meaningful to choose, skip the table and write one line in `blueprint.md` saying so and why. The user approves the table together with the specs in the approval step below.
5. Dispatch the `spec-reviewer` agent (from this plugin; in agents without it, run a fresh subagent with the instructions in `agents/spec-reviewer.md` next to FLOW.md, or do the review yourself) on both files. Fix what it finds that is clear-cut; turn the rest into questions.
6. Ask the user any remaining questions in one round, each with a recommended answer. Update the files.
7. Ask for approval: "Approve specs, blueprint and the reuse table for building?" After a yes, record `<date> Specs approved.` in `decisions.md`, add one line per reuse choice (`<date> Reuse table: <part>: <choice> (<reason>).`, or `<date> Reuse table: skipped (<reason>).`), and set `step: specs`.
8. Optional: if the user works from an issue tracker, tell them they can type `/to-spec` and `/to-tickets` (mattpocock-skills) to publish these as tracker issues.
9. Finish with: "Next: **Build** (`/idea-build:build`)."

## FLOW (shared rules)

Read the Idea Build flow rules once per session before acting: `${CLAUDE_PLUGIN_ROOT}/FLOW.md` in Claude Code and Cowork. In other agents, where that path is not filled in, read `~/.agents/idea-build/FLOW.md`.
