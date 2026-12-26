# Install for any agent

Idea Build is plain text: folders with a `SKILL.md` file inside. Any agent that reads that format can use it. For Claude Code, use the [plugin install](../README.md#claude-code) instead.

## Where each agent looks

| Agent | Reads `~/.agents/skills` | Tested here |
| --- | --- | --- |
| Codex | Yes | Finds all 8 skills, and ran the Idea step |
| Grok | Yes | Finds all 8 skills |
| Gemini CLI | Yes | Finds all 8 skills |
| Hermes | After [one setting](#hermes) | Finds all 8 skills |
| Cursor | Yes, per its documentation | Not tested |
| GitHub Copilot | Yes, per its documentation | Not tested |
| OpenCode | Yes, per its documentation | Not tested |

Tested on macOS in December 2026 with Codex 0.180.0, Grok 1.0.116, Gemini CLI 0.74.1 and Hermes 1.1.1.

## 1. Add Idea Build

### macOS and Linux

```bash
git clone https://github.com/weaamb11/idea-build ~/.agents/idea-build
```

```bash
mkdir -p ~/.agents/skills && ln -s ~/.agents/idea-build/skills/* ~/.agents/skills/
```

Keep the first folder exactly as written. The skills look there for their shared rules, `FLOW.md`, and for the two reviewer instructions in `agents/`.

### Windows

In PowerShell. This copies the skills instead of linking them, so repeat the second command after each update:

```powershell
git clone https://github.com/weaamb11/idea-build "$HOME\.agents\idea-build"
```

```powershell
New-Item -ItemType Directory -Force "$HOME\.agents\skills" | Out-Null; Copy-Item -Recurse -Force "$HOME\.agents\idea-build\skills\*" "$HOME\.agents\skills\"
```

The Windows commands have not been tested yet. If one fails, please [open an issue](https://github.com/weaamb11/idea-build/issues).

### Hermes

Add the shared folder to `~/.hermes/config.yaml`. If the file already has a `skills:` section, add to it:

```yaml
skills:
  external_dirs:
    - ~/.agents/skills
```

Check it with `hermes skills list`.

### An agent with its own skills folder

Link or copy the folders inside `skills/` into that agent's folder. Keep the clone at `~/.agents/idea-build`.

### An agent with no skills support

Tell it to read the files directly. It needs access to your files:

> Read ~/.agents/idea-build/FLOW.md and ~/.agents/idea-build/skills/idea/SKILL.md, then follow them for this idea: ...

Change `idea` to the step you want.

## 2. Add the companion skills

The steps call skills by other authors. These commands use the [`skills` installer](https://github.com/vercel-labs/skills), which needs [Node.js](https://nodejs.org). `-a codex` puts them in the shared `~/.agents/skills` folder that the agents above read:

```bash
npx skills add mattpocock/skills -g -a codex -s grilling domain-modeling research prototype code-review handoff writing-for-agents wayfinder to-spec to-tickets implement implement-spec retro setup-matt-pocock-skills
```

```bash
npx skills add obra/superpowers -g -a codex -s writing-plans subagent-driven-development executing-plans test-driven-development writing-skills using-git-worktrees
```

```bash
npx skills add anthropics/skills -g -a codex -s skill-creator
```

You can start without them. Idea and Size don't need them, and the other steps say what is missing and continue with a simpler method.

## 3. Check it works

Start a new session and say:

> Capture this idea: a checklist that reminds me what to pack for a trip.

You should get a new folder under `ideas/` with a `brief.md` inside.

## What differs outside Claude Code

- **Commands:** the skills mention commands such as `/idea-build:grill`. In other agents, ask in words: "Grill me on this idea".
- **Reviewers:** Size and Specs use a second reviewer. If your agent can't start one, it does the review itself.
- **Startup list:** the list of open ideas at the start of a session appears only in Claude Code. Elsewhere, ask "Which ideas in the ideas folder are still open?"
- **Plugin tests:** building or testing a Claude plugin still needs Claude Code.

## Update

```bash
git -C ~/.agents/idea-build pull
```

```bash
npx skills update -g
```

The second command updates every skill you installed with that installer, not only the companions.

## Remove

This removes only the links that point to Idea Build:

```bash
find ~/.agents/skills -maxdepth 1 -type l -lname '*idea-build/skills/*' -delete
```

Then delete the folder `~/.agents/idea-build`. Your own `ideas/` folders are not touched.
