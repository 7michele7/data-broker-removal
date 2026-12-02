# Codex setup

Codex follows the same open agent-skills standard as Claude Code and OpenCode.
User-scope skills live in `~/.agents/skills/`.

## Install

```sh
./install.sh codex
```

By hand:

```sh
mkdir -p ~/.agents/skills
cp -R universal ~/.agents/skills/data-broker-removal
mkdir -p ~/.agents/skills/data-broker-removal/agents
cp setups/codex/agents/openai.yaml ~/.agents/skills/data-broker-removal/agents/
```

Expected layout:

```
~/.agents/skills/data-broker-removal/SKILL.md
~/.agents/skills/data-broker-removal/agents/openai.yaml
~/.agents/skills/data-broker-removal/references/request-template.md
~/.agents/skills/data-broker-removal/references/brokers-seed.json
```

## Run

In Codex CLI or the IDE extension:

```
$data-broker-removal
```

or explicitly open the skill picker with `/skills` and choose **Data Broker
Removal**. Plain language also triggers it, because the description carries the
usual phrases: "remove my data from data brokers", "do what Incogni does",
"GDPR erasure request".

Codex custom prompts in `~/.codex/prompts/` are deprecated, so there is no
`/privacy-cleanup` file for Codex. Use `$data-broker-removal`, or add this line
to your `AGENTS.md` if you want the campaign to be the default for a repo:

```md
For any data-broker or GDPR erasure work, use the `data-broker-removal` skill.
```

Codex detects skill changes automatically. If the skill does not appear, restart
Codex.

## Project scope

For a repository-local install, copy the folder to `.agents/skills/` at the
repository root. Codex scans `.agents/skills` from the working directory up to
the repository root.

## Disable without deleting

In `~/.codex/config.toml`:

```toml
[[skills.config]]
name = "data-broker-removal"
enabled = false
```
