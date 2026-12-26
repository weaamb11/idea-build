---
name: idea
description: "Step 1 of Idea Build: capture a new idea and open its idea folder with a short brief. Use only when the user asks in words like \"capture this idea\", \"start Idea Build for this\", \"new idea for Idea Build\", or \"open an idea brief for this\". Not for ordinary brainstorming or quick questions."
---

# Idea (step 1 of 7)

Capture the idea fast, without judging it yet. Shared rules: see FLOW below.

## Steps

1. Take the idea from the user's message. If there is none, ask for it in one sentence.
2. Pick a short slug and create `ideas/<yyyy-mm>-<slug>/` in the current working folder (or where the user says).
3. Fill `brief.md` from what you already know. Look up anything you can (files, connectors, earlier conversations) before asking. Template:

   ```
   ---
   title: <plain name>
   step: idea
   route: undecided
   created: <today>
   ---
   # <title>

   ## The idea in one sentence
   ## Problem it solves
   ## Who has the problem, and how often
   ## What "done" looks like
   ## Where it came from
   ## First guess at size
   just do it / skill / plugin / app, with one line of why (a guess only; Size decides)
   ## Open questions
   ```

4. If a section can't be filled, ask at most three quick questions in one round, each with a recommended answer. Leave the rest as open questions for Grill.
5. Create `decisions.md` with one line: `<date> Idea captured.`
6. Show the brief in five lines or fewer and finish with: "Saved to `ideas/<slug>/brief.md`. Next: **Grill** (`/idea-build:grill`)."

Do not start designing or building. If the idea is obviously a one-minute task, say so and offer to just do it now instead.

## FLOW (shared rules)

Read the Idea Build flow rules once per session before acting: `${CLAUDE_PLUGIN_ROOT}/FLOW.md` in Claude Code and Cowork. In other agents, where that path is not filled in, read `~/.agents/idea-build/FLOW.md`.
