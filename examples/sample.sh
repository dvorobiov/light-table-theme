#!/usr/bin/env bash
# Watch a directory and run a command on every change.
set -euo pipefail

usage() {
    cat <<EOF
Usage: $0 <path> <command> [args...]
  Watches <path> recursively (via fswatch) and runs the command on changes.
  Clears the screen between runs.
EOF
    exit 1
}

[[ $# -lt 2 ]] && usage

readonly TARGET="$1"
shift
readonly CMD=("$@")

if ! command -v fswatch &>/dev/null; then
    echo "fswatch is required; install via 'brew install fswatch'" >&2
    exit 2
fi

echo "watching $TARGET"
fswatch -o "$TARGET" | while read -r _; do
    printf '\033[2J\033[H'
    if "${CMD[@]}"; then
        printf '\n[ok] %(%H:%M:%S)T\n' -1
    else
        printf '\n[fail %d] %(%H:%M:%S)T\n' "$?" -1 >&2
    fi
done
