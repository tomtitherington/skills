#!/bin/sh
# Remove symlinks created by install.sh.
# Usage: ./scripts/uninstall.sh [skill-name ...]
# With no arguments, removes every symlink in ~/.claude/skills that points into this repo.
# Never deletes real files or directories — only symlinks owned by this repo.
# POSIX sh — works on macOS and Linux.

set -eu

SCRIPT_DIR=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
REPO_DIR=$(CDPATH='' cd -- "$SCRIPT_DIR/.." && pwd)
SKILLS_SRC="$REPO_DIR/skills"
SKILLS_DEST="${CLAUDE_HOME:-$HOME/.claude}/skills"

if [ ! -d "$SKILLS_DEST" ]; then
    echo "nothing to uninstall: $SKILLS_DEST does not exist"
    exit 0
fi

# Resolve a symlink's target to an absolute path, portably.
# readlink -f exists on Linux but not on macOS (pre-Ventura),
# so we cd into the link's parent and stat it manually.
resolve_link() {
    link=$1
    target=$(readlink "$link") || return 1
    case "$target" in
        /*) printf '%s\n' "$target" ;;
        *)
            parent=$(CDPATH='' cd -- "$(dirname -- "$link")" && pwd)
            printf '%s/%s\n' "$parent" "$target"
            ;;
    esac
}

uninstall_one() {
    name=$1
    dest="$SKILLS_DEST/$name"

    if [ ! -L "$dest" ]; then
        if [ -e "$dest" ]; then
            echo "skip: $name (not a symlink — refusing to delete)" >&2
        else
            echo "skip: $name (not installed)"
        fi
        return 1
    fi

    target=$(resolve_link "$dest") || {
        echo "skip: $name (could not resolve symlink)" >&2
        return 1
    }

    case "$target" in
        "$SKILLS_SRC"/*)
            rm "$dest"
            echo "removed: $name"
            ;;
        *)
            echo "skip: $name (symlink points outside this repo: $target)" >&2
            return 1
            ;;
    esac
}

if [ "$#" -eq 0 ]; then
    # Sweep every symlink that points into our repo.
    for dest in "$SKILLS_DEST"/*; do
        [ -L "$dest" ] || continue
        name=$(basename "$dest")
        uninstall_one "$name" || true
    done
else
    for name in "$@"; do
        uninstall_one "$name"
    done
fi
