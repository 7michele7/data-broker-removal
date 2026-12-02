# Claude Code setup

## Install

```sh
./install.sh claude
```

By hand:

```sh
mkdir -p ~/.claude/skills ~/.claude/commands
cp -R universal ~/.claude/skills/data-broker-removal
cp setups/claude/commands/privacy-cleanup.md ~/.claude/commands/
```

Expected layout:

```
~/.claude/skills/data-broker-removal/SKILL.md
~/.claude/skills/data-broker-removal/references/request-template.md
~/.claude/skills/data-broker-removal/references/brokers-seed.json
~/.claude/commands/privacy-cleanup.md
```

Claude Code reads skills in `~/.claude/skills/<name>/SKILL.md`. The command file
is optional sugar; Claude Code still supports `.claude/commands/*.md`, and the
skill alone is enough.

## Run

```
/privacy-cleanup
```

or directly:

```
/data-broker-removal
```

Plain language also works — "remove my data from data brokers", "do what Incogni
does", "GDPR erasure request".

If the skill does not appear, run `/reload-skills`. Changes under
`~/.claude/skills/` are detected without a restart.

## Project scope

Commit the same files under `.claude/skills/data-broker-removal/` and
`.claude/commands/privacy-cleanup.md` to share the campaign with a team or use
it only in one repository.

## Cloud sessions

Skills in `~/.claude/skills/` are local only. Cowork and cloud sessions load
skills enabled for your claude.ai account, or skills committed to the project's
`.claude/skills/` directory.
