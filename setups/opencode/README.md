# OpenCode setup

## Install

```sh
./install.sh opencode
```

By hand:

```sh
mkdir -p ~/.config/opencode/skills ~/.config/opencode/commands
cp -R universal ~/.config/opencode/skills/data-broker-removal
cp setups/opencode/commands/privacy-cleanup.md ~/.config/opencode/commands/
```

Expected layout:

```
~/.config/opencode/skills/data-broker-removal/SKILL.md
~/.config/opencode/skills/data-broker-removal/references/request-template.md
~/.config/opencode/skills/data-broker-removal/references/brokers-seed.json
~/.config/opencode/commands/privacy-cleanup.md
```

The skill ID comes from the directory name: `data-broker-removal`.

## Run

In the OpenCode TUI:

```
/privacy-cleanup
```

Optional context is passed through:

```
/privacy-cleanup I live in Portugal, personal and work data, no ID uploads
```

You can also ask in plain language — "remove my data from data brokers", "do
what Incogni does", "GDPR erasure request" — and the skill description will
trigger it.

OpenCode reloads skills and commands on save. If the command does not appear,
run `/reload`, or restart OpenCode.

## Project scope

For a repo-local install, put the same files under `.opencode/skills/` and
`.opencode/commands/` in the project instead of `~/.config/opencode/`.
