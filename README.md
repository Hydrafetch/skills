# Hydrafetch skills

Skills that teach an agent to use the [Hydrafetch](https://hydrafetch.com) web data API well: which endpoint answers which question, what each one costs, and what not to do.

Each skill is a single `SKILL.md` under `skills/`, in the format described by the [agent skills discovery schema](https://schemas.agentskills.io/discovery/0.2.0/schema.json).

| Skill | For |
| --- | --- |
| `hydrafetch` | The entry point: which operation answers which question, what each costs |
| `where-to-use-hydrafetch` | Auditing a codebase for where it fits, and where it does not |
| `scrape-for-context` | One page as clean markdown for a model to read |
| `show-a-company-logo` | A real logo from a domain, for a browser or a server |
| `research-a-company` | A company profile from its domain |
| `extract-structured-data` | Typed JSON out of pages, by schema |
| `build-a-dataset` | Many pages at volume, as a table |

`hydrafetch` is the router: it carries the operation table, the error handling and a lookup from what the user is asking for to the skill that owns it. Load that one if you are only loading one. An agent arriving with no context at all should read [https://hydrafetch.com/start.md](https://hydrafetch.com/start.md) first, which routes between these skills, the endpoint reference, credentials and the worked examples.

They are published at `https://hydrafetch.com/.well-known/agent-skills/index.json`, with a `sha256` digest per file computed at publish time.

## Using them

Point an agent at the index, or copy a `SKILL.md` into whatever skills directory your client reads.

You need a Hydrafetch API key for anything in here to run. New workspaces get free credits with no card: https://app.hydrafetch.com

## Copies in the plugin repos

[Hydrafetch/mcp](https://github.com/Hydrafetch/mcp) and [Hydrafetch/grok-plugin](https://github.com/Hydrafetch/grok-plugin) carry their own copy of `skills/`, because Rakazo, Gemini CLI and Grok Build read skills from the plugin's own repo. After changing a skill here, run `scripts/sync-plugins.sh` from this repo with both plugin repos checked out next to it, then commit and push each one. In `grok-plugin`, also raise `version` in `.grok-plugin/plugin.json`, since the Grok marketplace moves its pinned commit only when the version changes. `scripts/sync-plugins.sh --check` reports any copy that has drifted.

## Contributing

A skill earns its place by encoding a *sequence* or a *judgement*, not by restating one endpoint. `research-a-company` is a skill because the order matters and the cheap call usually suffices; "call the scrape endpoint" is not.

Keep the cost of each step visible. An agent spending someone else's credits should know what it is spending.
