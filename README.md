# personal-skills

A personal collection of [Claude Code](https://claude.com/claude-code) skills.

Skills are reusable, model-invoked workflows. Each skill lives in its own directory under `skills/` with a `SKILL.md` file that Claude loads on demand when its trigger conditions match.

## Repository layout

```
personal-skills/
├── README.md
├── scripts/
│   ├── install.sh      # Symlink skills into ~/.claude/skills
│   ├── uninstall.sh    # Remove symlinks
│   └── list.sh         # Show installed status for each skill
└── skills/
    └── <skill-name>/
        ├── SKILL.md            # required — frontmatter + body
        ├── references/         # optional — long-form docs Claude loads on demand
        ├── scripts/            # optional — helper scripts the skill executes
        └── assets/             # optional — templates, examples, fixtures
```

Each skill is self-contained in its own directory. Nothing outside that directory should be required for the skill to work.

The install scripts are POSIX-shell compatible and work on macOS and Linux.

## Installing

Clone the repo somewhere on your machine. If the scripts don't have the executable bit set (e.g. you downloaded a zip rather than cloning, or git is configured to ignore file modes), make them executable first:

```sh
chmod +x scripts/*.sh
```

Then, from inside the repo, run:

```sh
./scripts/install.sh
```

This creates symlinks from `~/.claude/skills/<skill>` to `skills/<skill>` in this repo, so edits in the repo are immediately picked up by Claude Code.

Install a single skill:

```sh
./scripts/install.sh distill-idea
```

Check what's installed:

```sh
./scripts/list.sh
```

Uninstall everything (or one skill):

```sh
./scripts/uninstall.sh
./scripts/uninstall.sh distill-idea
```

The install script refuses to overwrite a non-symlink at the target path. If you have a hand-written skill at `~/.claude/skills/<name>`, move it into this repo first.

## Using a skill

Once installed, skills are auto-discovered by Claude Code on the next session. Claude invokes a skill when the user's request matches the triggers in its `description` frontmatter. You can also invoke one explicitly:

```
/<skill-name>
```

## Writing a new skill

1. Create `skills/<your-skill-name>/SKILL.md`.
2. Add YAML frontmatter with `name` and `description`. The `description` is the only thing Claude reads when deciding whether to use the skill — be specific about the triggers (the phrases, intents, or file patterns that should activate it) and what _not_ to use it for.
3. Write the body as instructions to Claude, not as docs for a human reader. Use second-person imperative ("Ask the user X", "Do not do Y").
4. Keep `SKILL.md` short. Push long content (templates, examples, reference material) into `references/` or `assets/` inside the skill directory and have `SKILL.md` tell Claude when to load them.
5. Run `./scripts/install.sh <your-skill-name>` and try it in a fresh Claude Code session.

### SKILL.md frontmatter

```yaml
---
name: your-skill-name
description: One paragraph. What the skill does, when to use it, and — explicitly — when not to. Include the trigger phrases users tend to say.
---
```

`name` must match the directory name and be kebab-case.

## Updating

Because installs are symlinks, `git pull` is all you need to get the latest version of every skill.

New skills added to the repo are not auto-linked — re-run `./scripts/install.sh` after a pull to pick them up.
