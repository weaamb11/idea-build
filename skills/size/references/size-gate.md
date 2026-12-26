# Size gate

Answer in order. The first "yes" sets the route.

| # | Question | If yes |
| --- | --- | --- |
| 0 | Does something ready already do it, or most of it? Walk the reuse ladder below first. | **adopt** |
| 1 | Is it done once, in one sitting, with no reuse expected? | **just-do-it** |
| 2 | Will anyone use it outside Claude, or does it need its own interface, stored data, logins, or to run on a server or schedule outside Claude? | **app** |
| 3 | Does it need two or more distinct workflows, a subagent, an always-on rule (hook), a connector or MCP server, or will other people or other agents install it as a package? | **plugin** |
| 4 | Is it a prompt or playbook you would otherwise repeat (three or more times), or a fixed procedure with templates or scripts? | **skill** |
| 5 | None of the above | **just-do-it**, and revisit if it comes back |

## Reuse ladder (row 0, the ponytail check)

Look it up yourself before routing; stop at the first rung that covers the core job:

1. **Needed at all?** If the problem goes away with a habit or a one-line rule, say so: route **just-do-it**.
2. **Already have it?** Search the skills and plugins this agent can see (the session's skill list and any skill folders the user keeps) and the `ideas/` folder for an earlier idea that was parked or built.
3. **Another agent or tool owns it?** Check the user's connectors, MCP servers and any other AI agents or tools they already use.
4. **Off the shelf?** Search the official plugin marketplace, GitHub and skill directories (a research subagent is fine) with at least 3 phrasings: the product name, the problem without a product, and "alternatives to".

If a rung covers 70% or more of the job, the route is **adopt**: run **Audit** on it next, then install it as is or add a thin personal wrapper. Record what was found and why it was or was not enough in `decisions.md`, even when nothing fits.

## Fog test (decides whether Map runs)

Run Map if any of these hold:

- The route is **app**.
- The route is **plugin** with three or more components.
- Three or more of these are true: several systems or data sources involved; four or more acceptance criteria; personal or customer data involved; more than one working session needed; someone other than the user will maintain it; a compliance, security or money question is open.
- The user can't yet say what "done" looks like in one sentence.

## Signals that a route is wrong

- A "skill" whose description needs "and" three times is probably a plugin.
- A "plugin" whose skills always run in the same order with no branching may be one skill with references.
- An "app" whose only user is the user, inside Claude, is probably a plugin.
- If a just-do-it task has come back a third time, promote it to a skill.
