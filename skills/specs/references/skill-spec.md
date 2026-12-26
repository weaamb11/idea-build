# Spec: <skill name>

## Purpose
One sentence: what the skill does and for whom.

## When it should run
- Trigger phrases and situations (at least five real examples)
- Run by the user only, or may Claude pick it up by itself?

## When it should NOT run
- Near-miss requests that belong to another skill (at least three)

## Inputs
What the user or context provides; what the skill looks up itself (files, connectors, web).

## Steps
Numbered, in order, with the decision points.

## Output
Exact format, location and length. Include one full example.

## Acceptance criteria
Testable statements, one per row.

| Criterion | Proven by (script or test / run record / separate reviewer / user) |
| --- | --- |

## Test prompts
Three to five realistic prompts with the expected result, used later as evals.

## Actions that can't be undone
Send, delete, pay, publish: list each one, how it waits for the user's yes, and the permission or hook that blocks it where the agent supports one. Or write "none".

## Constraints
Tone, language, privacy, tools it must not use.

## Open questions
