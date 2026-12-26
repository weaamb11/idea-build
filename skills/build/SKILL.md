---
name: build
description: "Step 6 of Idea Build: build approved specs along the chosen route, a skill with skill-creator, a plugin packaged and validated, or an app through Superpowers with tests and code review. Use only when the user asks in words like \"build this idea from the approved specs\", \"start the Idea Build build step\", or \"build the blueprint\", and only after specs are approved."
---

# Build (step 6 of 7)

Build exactly what `spec.md` and `blueprint.md` describe, using the original upstream builders. Shared rules: see FLOW below.

## Before building

1. Read `brief.md`, `decisions.md`, `spec.md`, `blueprint.md`.
2. Check `decisions.md` has "Specs approved". If not, stop and point to **Specs**.
3. Read the approved reuse table in `blueprint.md` (and the `Reuse table:` lines in `decisions.md`) and follow it: reuse, use the library or tool, or build each part as approved.
4. Confirm where the output will live (for example `~/.claude/skills/`, a plugin folder, a marketplace repo, or an app repo) in one line, with your recommendation.

## When the reuse table doesn't hold

If a chosen library or tool doesn't fit once you try it, or a clearly better option turns up, stop that part. Do not switch on your own: come back to the user with the options (benefit, cost, risk) and your recommendation, then follow their choice and log it in `decisions.md` as `<date> Reuse change: <part>: <old> -> <new> (<reason>).`

## Reuse first, in the code too

Small code-level reuse stays automatic and needs no approval. If the `ponytail` skill is available, follow its reuse ladder for every piece of code: does it need to exist, is it already in the codebase, the standard library, the platform, an installed dependency, can it be one line, and only then the minimum that works with a test for any logic. It never cuts validation, error handling, security or accessibility. If it is not available, apply the same ladder yourself.

## By route

### skill
1. **Prove the need first.** Before writing anything, run the spec's test prompts without the skill, each in a fresh session or subagent that hasn't seen the spec, and save the prompts and results in the idea folder under `baseline/`. Repeat a borderline result, since output varies between runs. Check them against the acceptance criteria:
   - They already meet the criteria: stop and tell the user. Recommend dropping the idea, or shrinking it to the part that failed.
   - Some fail: list the failures in `build-log.md`. The skill is written to fix these, and nothing else.
   This is the failing test that `writing-skills` (superpowers) asks for. When changing a skill that already exists, the baseline is its current version.
2. Call the Skill tool for `skill-creator`. Give it the spec and blueprint as the brief, the spec's test prompts as its first evals, and the `baseline/` results as its first without-skill runs.
3. Let skill-creator run its full loop: draft, run test prompts with and without the skill, grade, show the review, and tune the description for triggering. Grade each criterion the way its *Proven by* says, and follow the failed-check rule in FLOW.md between rounds.
4. Keep frontmatter portable unless the spec needs Claude-only fields: `name`, `description`, and optionally `license`, `compatibility`, `metadata`, `allowed-tools`.

### plugin
1. Build each skill as in the skill route above, baseline first. If one skill turns out not to be needed, ask the user before dropping it from the plugin.
2. Add agents, hooks and MCP config from the blueprint. Reference bundled files with `${CLAUDE_PLUGIN_ROOT}`.
3. Write `.claude-plugin/plugin.json` (name, version, description, `dependencies` for upstream plugins) and add the plugin to a marketplace file if the user keeps one.
4. Run `claude plugin validate <plugin folder>` and fix every error.
5. Create evals with `claude plugin eval init` from the plugin folder, then run `claude plugin eval .` and report WITH, W/OUT and the difference per case. Follow the failed-check rule in FLOW.md between rounds.

### app
1. Make sure the work happens in its own repo or git worktree (Superpowers `using-git-worktrees`), never in the idea folder.
2. Call the Skill tool for `subagent-driven-development` (superpowers) to execute `blueprint.md`; use `executing-plans` if subagents are not available.
3. Every task follows `test-driven-development` (superpowers). For a UI or behavior question, use `prototype` (mattpocock-skills) first.
4. Before calling it done, call the Skill tool for `code-review` (mattpocock-skills) against the spec, and fix what it finds. If the `ponytail-review` skill is available, also call it on the change: it reads the connected code, not only the diff.
5. If the user prefers Matt Pocock's build flow, tell them they can type `/implement` or `/implement-spec` instead.

### just-do-it
Do the task directly, then record what was done.

## After building

1. Go through the spec's acceptance criteria one by one and record the proof for each in `build-log.md`. Mark any without proof "not proven"; do not call it done. Check that every action listed as having no undo waits for the user's yes.
2. Write `build-log.md`: what was built, where it lives, how to run or install it, test and eval results, known gaps.
3. Set `step: build` in `brief.md` and append `<date> Built: <what>, at <where>.` to `decisions.md`.
4. Finish with how to try it now, and: "Next: **Polish** (`/idea-build:polish`) after you have used it a few times."

## FLOW (shared rules)

Read the Idea Build flow rules once per session before acting: `${CLAUDE_PLUGIN_ROOT}/FLOW.md` in Claude Code and Cowork. In other agents, where that path is not filled in, read `~/.agents/idea-build/FLOW.md`.
