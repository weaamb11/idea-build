# Idea Build (idea-build)

Seven steps from a raw idea to the right-sized build. Run each by name:

| Step | Type this | What it does |
| --- | --- | --- |
| 1 | `/idea-build:idea` | Capture the idea in a brief |
| 2 | `/idea-build:grill` | Interview you (the original Grill with docs) |
| 3 | `/idea-build:size` | Pick the route: just do it, skill, plugin or app |
| 4 | `/idea-build:map` | Scope it; big foggy work goes to the original Wayfinder |
| 5 | `/idea-build:specs` | Spec (what and why) plus blueprint (how) with a reuse, library or build choice per part, then approval |
| 6 | `/idea-build:build` | Test without the skill first, then build with skill-creator, or Superpowers for apps, following the approved reuse table |
| 7 | `/idea-build:polish` | Evals, retro and improvements, repeated over time |
| Side | `/idea-build:audit` | Audit any existing skill: safety, where it fits, lessons, personalize without forking |

Typing `/idea`, `/grill` and so on usually works too, unless another plugin uses the same name. Claude can also start a step when you ask with its trigger phrase, such as "interview me for this scope" for Grill.

## No forks

This plugin copies no upstream skill. It calls the originals by name and declares them as dependencies, so installing it installs them, and their updates reach you automatically:

- `mattpocock-skills` (grilling, domain-modeling, wayfinder, research, prototype, code-review, retro and more)
- `superpowers` (writing-plans, subagent-driven-development, test-driven-development, writing-skills)
- `skill-creator`

Wayfinder, to-spec, to-tickets, implement and retro are user-only by their author's design. The steps tell you when to type them; they never run them for you.

## Install (Claude Code)

In a terminal, run these one at a time:

```bash
claude plugin marketplace add anthropics/claude-plugins-official
```

```bash
claude plugin marketplace add weaamb11/idea-build
```

```bash
claude plugin install idea-build@idea-build-marketplace
```

Then start a new Claude Code session and type `/idea-build:idea`.

The first command adds the official marketplace that the three upstream plugins come from. If you already have it, nothing changes. If a step reports a missing upstream plugin, install it by name, for example `claude plugin install superpowers@claude-plugins-official`.

## Update

To get new versions automatically, open `/plugin` in Claude Code, go to the Marketplaces tab and turn on auto-update for `idea-build-marketplace`. To update by hand:

```bash
claude plugin marketplace update idea-build-marketplace
```

```bash
claude plugin update idea-build@idea-build-marketplace
```

## What runs automatically

One small script, `hooks/scripts/ideas-status.sh`, runs when a session starts. It lists your open ideas if the folder has an `ideas/` directory, and prints nothing otherwise. It only reads files and makes no network calls.

## Files it writes

Each idea gets `ideas/<yyyy-mm>-<slug>/` with `brief.md`, `decisions.md`, `scope-map.md`, `spec.md`, `blueprint.md`, `baseline/`, `build-log.md` and `polish.md`. Rules for all steps are in `FLOW.md`.

## Other agents

The skills are plain SKILL.md folders. For agents that read `~/.agents/skills/`, copy or link each folder under `skills/` there. Then copy `FLOW.md` and the `agents/` folder into `~/.agents/idea-build/`, where the skills look for the shared rules. Those agents also need the upstream skills installed their own way.

## License

Made by Weaam. MIT, see `LICENSE`. The upstream plugins are separate projects with their own authors and licenses.
