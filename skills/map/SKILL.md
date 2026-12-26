---
name: map
description: "Step 4 of Idea Build: map and scope an idea (destination, decisions so far, not yet specified, out of scope); big foggy multi-session work goes to the original Wayfinder skill. Use only when the user asks in words like \"map the scope of this idea\", \"scope this feature end to end\", \"run wayfinder on this idea\", or \"what is in and out of scope for this idea\"."
---

# Map (step 4 of 7): scope and wayfinder

Make the scope explicit before writing specs. Shared rules: see FLOW below.

## Choose the mode

- **Quick map** (default): the remaining fog can be cleared in this one session.
- **Wayfinder**: the work is too big or foggy for one session (several open decisions that each need research, a prototype, or another person). Wayfinder is Matt Pocock's original skill and only the user can start it.

Tell the user which mode you recommend and why, in one line.

## Quick map

1. Read `brief.md`, `decisions.md` and the glossary.
2. Call the Skill tool for `grilling` and `domain-modeling`, and grill **breadth-first**: fan out across the whole space to surface open decisions, rather than going deep on one.
3. Use the `research` skill or a subagent for facts; use the `prototype` skill when "how should it look or behave" is the real question.
4. Write `scope-map.md`:

   ```
   # Scope map: <title>
   ## Destination
   One or two lines: what reaching the end looks like.
   ## Decisions so far
   - <decision>: <one-line gist> (see decisions.md)
   ## Not yet specified
   In scope but not sharp enough yet.
   ## Out of scope
   - <item>: <why it is out>
   ## Risks and unknowns
   ```

5. Set `step: map` in `brief.md`, append key decisions to `decisions.md`, and finish with: "Next: **Specs** (`/idea-build:specs`)."

## Wayfinder hand-off

1. Write the **Destination** and **Notes** for the map in `scope-map.md`, plus the fog you can already see under **Not yet specified**.
2. Tell the user to type `/wayfinder` (in Claude Code it may show as `/mattpocock-skills:wayfinder`) and paste the destination line. If the folder has no tracker set up, Wayfinder uses local markdown files; `/setup-matt-pocock-skills` connects GitHub, Linear or Jira instead.
3. Each later session: the user runs `/wayfinder` with the map to resolve one ticket. When the map has no tickets and no fog left, copy the destination, decisions and out-of-scope list into `scope-map.md`, set `step: map`, and point to **Specs**.

Never resolve Wayfinder tickets yourself outside `/wayfinder`, and never build during Map.

## FLOW (shared rules)

Read the Idea Build flow rules once per session before acting: `${CLAUDE_PLUGIN_ROOT}/FLOW.md` in Claude Code and Cowork. In other agents, where that path is not filled in, read `~/.agents/idea-build/FLOW.md`.
