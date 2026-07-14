#!/bin/sh
# Show install status for every skill in the repo.
# Usage: ./scripts/list.sh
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

found=0
for src in "$SKILLS_SRC"/*/; do
    [ -d "$src" ] || continue
    found=1
    name=$(basename "$src")
    dest="$SKILLS_DEST/$name"

    if [ -L "$dest" ]; then
        target=$(resolve_link "$dest" 2>/dev/null || echo "?")
        case "$target" in
            "$src"|"${src%/}") status="installed" ;;
            *)                 status="installed (points elsewhere: $target)" ;;
        esac
    elif [ -e "$dest" ]; then
        status="conflict (non-symlink at $dest)"
    else
        status="not installed"
    fi

    printf '%-40s %s\n' "$name" "$status"
done

if [ "$found" -eq 0 ]; then
    echo "no skills found in $SKILLS_SRC"
fi
