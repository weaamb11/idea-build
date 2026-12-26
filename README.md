# Idea Build

**Take an idea from one rough sentence to the right-sized build, in seven steps, with the AI agent you already use.**

[![License: MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE)
[![Agent Skills: SKILL.md](https://img.shields.io/badge/agent%20skills-SKILL.md-blue)](docs/other-agents.md)

Idea Build is a set of eight skills for AI agents. It interviews you about an idea, checks whether something ready already does the job, picks the smallest thing worth building, writes the specs, and builds only after you approve them.

It works with **any agent that can read `SKILL.md` files**, not only Claude: Codex, Hermes, Grok, Cursor, Gemini CLI, GitHub Copilot, OpenCode and others.

**Contents:** [Why use it](#why-use-it) · [How it works](#how-it-works) · [Install](#install) · [Your first idea](#your-first-idea) · [The steps](#the-steps) · [What it writes](#what-it-writes) · [Update or remove](#update-or-remove) · [Safety](#safety) · [Troubleshooting](#troubleshooting) · [Help and contributing](#help-and-contributing)

## Why use it

AI agents start building quickly, often before anyone has agreed what to build. Idea Build slows down the part that matters:

- **You may not need to build.** It searches for something ready first, and a second reviewer argues for the smallest option.
- **You decide, the agent does the homework.** It looks facts up itself. Each question it asks comes with a recommended answer.
- **Nothing is built without your approval** of the specs.
- **"Done" needs proof.** Every requirement says how it will be checked.
- **You can stop and continue anywhere.** Everything is saved as plain text files, so another session, or another agent, can pick it up.

It is for anyone with an idea for a prompt, skill, plugin or app. You don't need to write code to use the planning steps. For a one-minute task, just ask your agent directly.

## How it works

```mermaid
flowchart TD
    accTitle: The Idea Build flow
    accDescr: An idea is captured, questioned and sized. Sizing leads to doing it now, adopting something ready through Audit, or building. Building goes through an optional Map step, then Specs, your approval, Build and Polish.

    A["<b>1. Idea</b><br/>Write it down"] --> B["<b>2. Grill</b><br/>Get interviewed"]
    B --> C(["<b>3. Size</b><br/>You pick the route"])
    C -->|"One-off task"| D["Just do it"]
    C -->|"Something ready exists"| E["<b>Audit</b><br/>Check, then use"]
    C -->|"Build it, large or unclear"| G["<b>4. Map</b><br/>Set the scope"]
    C -->|"Build it, small and clear"| H["<b>5. Specs</b><br/>What, why, how"]
    G --> H
    H --> I(["<b>You approve</b><br/>or ask for changes"])
    I --> J["<b>6. Build</b><br/>Make and prove"]
    J --> K["<b>7. Polish</b><br/>Improve with use"]

    classDef you fill:#1f6feb,stroke:#1f6feb,color:#ffffff
    class C,I you
```

The blue boxes are the two points where the flow waits for your decision. "Build it" means a skill, a plugin or an app. You can repeat Polish for as long as you use the result. Audit also works alone, on any skill you find online or already have.

## Install

Pick the section for your agent.

### Claude Code

Run these one at a time in a terminal:

```bash
claude plugin marketplace add anthropics/claude-plugins-official
```

```bash
claude plugin marketplace add weaamb11/idea-build
```

```bash
claude plugin install idea-build@idea-build-marketplace
```

This also installs the three [companion plugins](#built-on-other-peoples-work). Start a new session when it finishes.

### Codex, Grok, Cursor, Gemini CLI, Copilot, OpenCode

These agents all read skills from the same folder, `~/.agents/skills`, so one install covers them all. On macOS or Linux:

```bash
git clone https://github.com/weaamb11/idea-build ~/.agents/idea-build
```

```bash
mkdir -p ~/.agents/skills && ln -s ~/.agents/idea-build/skills/* ~/.agents/skills/
```

Then add the companion skills, which the later steps rely on: see [Install for any agent](docs/other-agents.md#2-add-the-companion-skills). Start a new session when you finish.

### Hermes

Do the two commands above, then point Hermes at the folder in `~/.hermes/config.yaml`. If the file already has a `skills:` section, add to it:

```yaml
skills:
  external_dirs:
    - ~/.agents/skills
```

### Windows, or an agent not listed here

See [Install for any agent](docs/other-agents.md). It covers Windows, agents with a different skills folder, and agents with no skills support.

## Your first idea

1. Open your agent in the folder where you want the notes kept.
2. Say it in your own words. This works in every agent:

   > Capture this idea: a skill that turns my meeting notes into a follow-up email.

3. The agent creates a short brief, `ideas/<year-month>-<name>/brief.md`, and tells you the next step.
4. Continue with: "Grill me on this idea."

See [a worked example](docs/example.md) for what a brief looks like and what to say at each step.

## The steps

| Step | Say something like | What you get |
| --- | --- | --- |
| 1. Idea | "Capture this idea: ..." | A one-page brief |
| 2. Grill | "Grill me on this idea" | Clear answers and a list of decisions |
| 3. Size | "Size this idea" | The route: use something ready, just do it, skill, plugin or app |
| 4. Map | "Map the scope of this idea" | What is in, what is out, what is still unknown |
| 5. Specs | "Write the specs and blueprint for this idea" | What to build and how, ready for your approval |
| 6. Build | "Build this idea from the approved specs" | The finished thing, with proof for each requirement |
| 7. Polish | "Polish this skill with evals" | Improvements tested before and after |
| Audit | "Audit this skill" | A safety and quality review of any skill |

Map is only needed for larger or unclear ideas. Size tells you.

**Typing a command instead.** In Claude Code, type `/idea-build:idea`, `/idea-build:grill` and so on. Other agents use their own style, so the phrases above are the safest choice.

## What it writes

Each idea has its own folder, inside the folder you are working in:

| File | Written by | Contents |
| --- | --- | --- |
| `brief.md` | Idea, Grill | The problem, who has it, what done looks like, current step |
| `decisions.md` | Every step | Dated decisions, newest last |
| `scope-map.md` | Map | Destination, in scope, out of scope, unknowns |
| `spec.md` | Specs | What and why, with a proof for each requirement |
| `blueprint.md` | Specs | How: parts, plan, and what to reuse or build |
| `baseline/` | Build | Results without the new skill, for comparison |
| `build-log.md` | Build | What was built, where it is, how it was checked |
| `polish.md` | Polish | Test results and improvements |
| `audit.md`, `source/` | Audit | The review, and a copy of the skill reviewed |

The rules every step follows are in [FLOW.md](FLOW.md).

## Update or remove

**Claude Code.** For automatic updates, open `/plugin`, go to the Marketplaces tab and turn on auto-update for `idea-build-marketplace`. To update by hand:

```bash
claude plugin marketplace update idea-build-marketplace
```

```bash
claude plugin update idea-build@idea-build-marketplace
```

To remove it:

```bash
claude plugin uninstall idea-build@idea-build-marketplace
```

**Other agents.** To update:

```bash
git -C ~/.agents/idea-build pull
```

To remove it, follow [these steps](docs/other-agents.md#remove). What changed in each version is in the [changelog](CHANGELOG.md).

## Safety

- **Your notes stay in your folder.** Idea Build has no server and collects nothing. Your agent still sends what it reads to its own AI provider, as usual.
- **One script runs by itself, in Claude Code only.** [`ideas-status.sh`](hooks/scripts/ideas-status.sh) lists your open ideas when a session starts. It only reads files and makes no network calls.
- **Actions that can't be undone** (send, delete, pay, publish) are listed in the specs, and the thing you build should wait for your yes on each one.
- **Skills are instructions your agent follows.** Read any skill before installing it, including this one.

## Troubleshooting

| Problem | What to do |
| --- | --- |
| The agent doesn't know the skills | Start a new session. Then check that the folders are in `~/.agents/skills`, or run `claude plugin list` in Claude Code. |
| The wrong skill answers | Names like `build` and `map` are common. Say "use the Idea Build map skill". |
| `ln` says "File exists" | You already have a skill with that name. That one was skipped and the rest were linked. |
| "Missing upstream skill" | Add the [companion skills](docs/other-agents.md#2-add-the-companion-skills). Until then the step continues with a simpler method. |
| The agent can't find `FLOW.md` | Outside Claude Code it must be at `~/.agents/idea-build/FLOW.md`. Clone to that exact folder. |

## Built on other people's work

Idea Build copies no other skill. It calls the originals by name, so you get their authors' updates:

| Companion | Used for |
| --- | --- |
| [Matt Pocock's skills](https://github.com/mattpocock/skills) | Interviewing, research, prototypes, code review |
| [Superpowers](https://github.com/obra/superpowers) | Plans, test-first building, writing skills |
| [skill-creator](https://github.com/anthropics/skills) | Creating and testing skills |

[Ponytail](https://github.com/DietrichGebert/ponytail) is optional, for keeping code small. A few of Matt Pocock's skills, such as `wayfinder` and `retro`, only run when you type them. The steps tell you when.

## Help and contributing

Questions, problems and suggestions are welcome in [Issues](https://github.com/weaamb11/idea-build/issues). For a problem, include your agent's name and version, the step, and what you expected.

To propose a change, open a pull request. Keep skills in plain `SKILL.md` format so they work in every agent, and update the docs in the same pull request.

## License

Made by Weaam. [MIT](LICENSE): use it, change it, share it. The companion skills have their own authors and licenses.
