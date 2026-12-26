# Spec: <plugin name>

## Purpose
One sentence: the job the plugin does end to end.

## Users and surfaces
Who installs it; where it runs (Claude Code, Cowork, chat, other agents).

## Components
| Component | Type (skill, agent, hook, MCP, command) | Job | Runs by (user or Claude) |
| --- | --- | --- | --- |

## How they work together
The usual sequence and the branches.

## Dependencies
Upstream plugins and connectors it needs, and what happens if one is missing.

## Per-skill specs
One short block per skill, following the skill spec template (purpose, triggers, non-triggers, output, test prompts).

## Acceptance criteria
End-to-end checks, one per row.

| Criterion | Proven by (script or test / run record / separate reviewer / user) |
| --- | --- |

## Evals
Cases for `claude plugin eval`: prompt, what should happen, how to grade it.

## Actions that can't be undone
Send, delete, pay, publish: list each one, how it waits for the user's yes, and the permission or hook that blocks it where the agent supports one. Or write "none".

## Out of scope

## Open questions
