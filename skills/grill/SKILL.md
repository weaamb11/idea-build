---
name: grill
description: "Step 2 of Idea Build: a relentless interview about an idea, one round of numbered questions with recommended answers, using the original Grill with docs (grilling plus domain-modeling). Use only when the user asks in words like \"interview me for this scope\", \"interview me for this feature\", \"grill me on this idea\", or \"grill this scope with docs\". Not for a plain \"interview me\" about unrelated topics such as job interviews."
---

# Grill (step 2 of 7): interview me

This step is Matt Pocock's **Grill with docs**, run from the original skills so every upstream update applies here. Grill with docs is exactly "call the `grilling` skill and the `domain-modeling` skill", so this skill does the same and adds only the idea-folder bookkeeping. Shared rules: see FLOW below.

## Steps

1. Find the current idea folder (see FLOW.md). Read `brief.md` and `decisions.md`.
2. Call the Skill tool for `grilling`, then for `domain-modeling` (both from the mattpocock-skills plugin). Follow them as written. If either is missing, tell the user to run `claude plugin install mattpocock-skills@claude-plugins-official`, then continue with the same method: rounds of numbered questions, a recommended answer for each, facts looked up rather than asked.
3. Add these points to the grilling:
   - Open with **why**: the outcome the user wants and what happens if this never gets built.
   - Cover the questions Size will need: who uses it, how often, which systems or data it touches, whether anyone outside Claude uses it, and what a good result looks like (two or three concrete examples).
   - For facts, use the `research` skill or a subagent instead of asking.
4. Keep `domain-modeling`'s files inside the idea folder (`ideas/<slug>/GLOSSARY.md`, `ideas/<slug>/docs/adr/`) unless the idea lives in a code repo that already has them.
5. When the frontier is empty, ask the user to confirm shared understanding. Only then:
   - Rewrite `brief.md` with the settled answers and set `step: grill`.
   - Append each decision to `decisions.md` as `<date> <decision> (why)`.
6. Finish with a three-line summary and: "Next: **Size** (`/idea-build:size`)."

Do not design the solution or start building here.

## FLOW (shared rules)

Read the Idea Build flow rules once per session before acting: `${CLAUDE_PLUGIN_ROOT}/FLOW.md` in Claude Code and Cowork. In other agents, where that path is not filled in, read `~/.agents/idea-build/FLOW.md`.
