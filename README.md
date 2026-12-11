# Divergent skills

Skills that teach an AI agent to use [Divergent](https://usedivergent.com) through its MCP tools. Divergent is the decision space for teams and agents: agents do the work, people make the decisions.

The pack is the minimum an agent needs to use Divergent well. It is written for any model, from open-weight models to frontier models. Each rule gives its reason, so the agent can apply it to cases the rule does not name.

The skills use the [Agent Skills](https://agentskills.io) format: one folder per skill, with a `SKILL.md` that has a `name` and a "use when" `description`.

## The skills

| Skill | Use when |
|---|---|
| `divergent` | You connect to the Divergent MCP. Load it first. It routes to the others. |
| `divergent-decisions` | You ask the person a decision or a round of decisions. |
| `divergent-grilling` | You stress-test a plan or an idea with the person. |
| `divergent-jobs` | You take, do and finish jobs, or set up job pickup on a timer. |
| `divergent-plays` | You follow a play: its steps, its autonomy, when to ask. |
| `divergent-play-design` | You create or change a play or a playbook: the minimum decision points, in dependency order. |
| `divergent-assets` | You upload local files, libraries or references. |
| `divergent-keys` | An API key must reach Divergent. |

## Install

Connect your agent to the Divergent MCP first. The MCP address is in your Divergent workspace, under Settings > Agents. Add it to your client as a remote (HTTP) MCP server, as your client's MCP docs say. Then clone this repository and run the script for your client. Each script copies `skills/` into the client's skills folder and writes the pack version into each skill as `.divergent-version`. An older copy moves to `.divergent-backup/` in the same folder.

```sh
git clone https://github.com/divergent-hq/skills divergent-skills
cd divergent-skills
```

| Client | Command | Skills folder | Docs |
|---|---|---|---|
| Claude Code | `install/claude-code.sh` | `~/.claude/skills` (`--project`: `.claude/skills`) | [Claude Code skills](https://code.claude.com/docs/en/skills) |
| Codex | `install/codex.sh` | `~/.agents/skills` (`--project`: `.agents/skills`) | [Codex skills](https://learn.chatgpt.com/docs/build-skills) |
| opencode | `install/opencode.sh` | `~/.config/opencode/skills` (`--project`: `.opencode/skills`) | [opencode skills](https://opencode.ai/docs/skills/) |
| Hermes Agent | `install/hermes.sh` | `~/.hermes/skills/divergent` (`--project`: `.hermes/skills/divergent`) | [Hermes skills](https://hermes-agent.nousresearch.com/docs/user-guide/features/skills) |

Install once per machine for each client. opencode also reads `~/.claude/skills` and `~/.agents/skills`. If you installed for Claude Code or Codex, opencode already sees the skills. Do not install a second copy, or each skill shows twice.

To update, pull and run the same script again.

## Versions

Versions use the format `X.XX.XXX`, for example `0.01.000`. The current version is in `VERSION`. Changes are in `CHANGELOG.md`.

## Maintainers

`skills/divergent/references/domain.md` holds a block generated from the Divergent product glossary (VOCABULARY.md: Product objects; Decision space, Library and requests; the Decision row). Regenerate it with `scripts/gen-domain.sh <glossary file>`. Check it with `--check`.

## Licence

MIT. See `LICENSE`. `divergent-grilling` adapts Matt Pocock's `grilling` skill (MIT), with credit in the skill and in `LICENSE`.
