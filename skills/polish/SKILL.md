---
name: polish
description: "Step 7 of Idea Build: continuous improvement of something already built with Idea Build, using real feedback, evals, a retrospective, and before/after testing. Use only when the user asks in words like \"polish this skill with evals\", \"run a polish round on this plugin\", \"improve this build from my feedback\", or \"re-test this after the new model\"."
---

# Polish (step 7 of 7): continuous improvement

Make the built thing better with evidence, not guesses. Shared rules: see FLOW below.

## Steps

1. Read `brief.md`, `spec.md`, `build-log.md` and `polish.md` if it exists. Find where the built thing lives.
2. **Collect evidence** (look it up before asking):
   - What the user corrected or complained about (ask for two or three examples if none are recorded).
   - Places where it triggered when it should not have, or failed to trigger.
   - Eval results from earlier rounds.
3. **Test the current version**:
   - skill: call the Skill tool for `skill-creator` and run its eval and benchmark mode; add the new failure examples as eval cases first.
   - plugin: run `claude plugin eval .` in the plugin folder (create cases with `claude plugin eval init` if there are none); add cases for each new failure.
   - app: run the test suite; call `code-review` (mattpocock-skills) on recent changes. If the Ponytail skills are available, call `ponytail-audit` for a ranked whole-repo report (bugs, security, load, untested risk, what to delete) and `ponytail-debt` for the shortcuts it deferred.
4. **Retrospective**: list improvements, most severe first, each with the evidence behind it. Consider: parts that a ready-made skill, plugin or tool now covers (rerun the Size reuse ladder if it has been a while), parts that became costly to maintain (revisit their row in the blueprint's reuse table and propose a different choice with benefit, cost and risk), wrong or missing instructions, a description that triggers badly, steps that should be a script or hook, missing context or connectors, rules that belong in AGENTS.md, and parts to delete. For a coding session, the user can also type `/retro` (mattpocock-skills) for an environment review.
5. Ask the user which improvements to apply (recommend a set). Apply them through `skill-creator` for skills, or directly for plugin and app files, then re-run the same evals and show before and after. If a fix fails, follow the failed-check rule in FLOW.md: note expected, saw, what may change, already tried, and stop on a repeat.
6. If upstream skills changed since the last polish (check plugin versions with `claude plugin list`), note anything in this flow that should change.
7. Append to `polish.md`:

   ```
   ## <date> polish round <n>
   Evidence:
   Eval before -> after:
   Changes made:
   Deferred:
   Cost notes: (expensive steps worth reviewing later)
   ```

8. Set `step: polish` in `brief.md`, log `<date> Polish round <n>: <one line>.` in `decisions.md`, and suggest when to polish next (after a new model release, or in a month).

## FLOW (shared rules)

Read the Idea Build flow rules once per session before acting: `${CLAUDE_PLUGIN_ROOT}/FLOW.md` in Claude Code and Cowork. In other agents, where that path is not filled in, read `~/.agents/idea-build/FLOW.md`.
