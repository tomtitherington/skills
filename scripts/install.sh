#!/bin/sh
# Symlink skills from this repo into ~/.claude/skills.
# Usage: ./scripts/install.sh [skill-name ...]
# With no arguments, installs every skill in skills/.
# POSIX sh — works on macOS and Linux.

set -eu

SCRIPT_DIR=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
REPO_DIR=$(CDPATH='' cd -- "$SCRIPT_DIR/.." && pwd)
SKILLS_SRC="$REPO_DIR/skills"
SKILLS_DEST="${CLAUDE_HOME:-$HOME/.claude}/skills"

if [ ! -d "$SKILLS_SRC" ]; then
    echo "error: $SKILLS_SRC does not exist" >&2
    exit 1
fi

mkdir -p "$SKILLS_DEST"

install_one() {
    name=$1
    src="$SKILLS_SRC/$name"
    dest="$SKILLS_DEST/$name"

    if [ ! -d "$src" ]; then
        echo "skip: $name (no such skill in repo)" >&2
        return 1
    fi

    if [ ! -f "$src/SKILL.md" ]; then
        echo "skip: $name (missing SKILL.md)" >&2
        return 1
    fi

    if [ -L "$dest" ]; then
        # Existing symlink — replace it so we always point at the current repo path.
        rm "$dest"
    elif [ -e "$dest" ]; then
        echo "skip: $name (a non-symlink already exists at $dest — move it aside first)" >&2
        return 1
    fi

    ln -s "$src" "$dest"
    echo "linked: $name"
}

if [ "$#" -eq 0 ]; then
    # Install every skill directory.
    for src in "$SKILLS_SRC"/*/; do
        [ -d "$src" ] || continue
        name=$(basename "$src")
        install_one "$name" || true
    done
else
    for name in "$@"; do
        install_one "$name"
    done
fi
