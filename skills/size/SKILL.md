---
name: size
description: "Step 3 of Idea Build: size an idea and choose its route (just do it, a skill, a plugin, or an app) with the size gate and a skeptic's second opinion. Use only when the user asks in words like \"size this idea\", \"what route should this idea take\", \"should this be a skill, a plugin or an app\", or \"run the size gate\"."
---

# Size (step 3 of 7)

Decide how much process this idea deserves. Shared rules: see FLOW below. Gate rules: [references/size-gate.md](references/size-gate.md).

## Steps

1. Find the current idea folder. Read `brief.md`, `decisions.md` and any glossary or decision records.
2. Walk the gate in `references/size-gate.md` top to bottom, starting with row 0, the reuse ladder: search for something ready before proposing anything new. The first route that matches wins. Then check the fog test.
3. Dispatch the `scope-skeptic` agent (from this plugin; in agents without it, run a fresh subagent with the instructions in `agents/scope-skeptic.md` next to FLOW.md, or do the review yourself) with the brief and your proposed route. It argues for the smallest route that would still work.
4. Present to the user:
   - The route, with the two or three facts that decided it.
   - What the reuse ladder found (or "nothing ready", with where you looked).
   - The skeptic's best argument and your view of it.
   - Whether Map is needed (fog test) and why.
   - What the route means next (which steps, which upstream tools).
   Ask one question: "Go with <route>?" with your recommendation.
5. After the user answers:
   - Set `route:` and `step: size` in `brief.md`.
   - Append to `decisions.md`: `<date> Route: <route>. Map: yes/no. Why: <one line>.`
6. Finish with the next step:
   - adopt: "Next: **Audit** (`/idea-build:audit`) on <the thing found>."
   - just-do-it: do it now in this session if the user agrees, then set `step: done`.
   - Map needed: "Next: **Map** (`/idea-build:map`)."
   - Otherwise: "Next: **Specs** (`/idea-build:specs`)."

## FLOW (shared rules)

Read the Idea Build flow rules once per session before acting: `${CLAUDE_PLUGIN_ROOT}/FLOW.md` in Claude Code and Cowork. In other agents, where that path is not filled in, read `~/.agents/idea-build/FLOW.md`.
