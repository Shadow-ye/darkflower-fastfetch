#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
DEST_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/fastfetch"

mkdir -p "$DEST_DIR"
cp "$ROOT_DIR/darkflower-fastfetch.logo" "$DEST_DIR/darkflower-fastfetch.logo"

if [ -f "$DEST_DIR/config.jsonc" ]; then
    BACKUP="$DEST_DIR/config.jsonc.backup.$(date +%Y%m%d-%H%M%S)"
    cp "$DEST_DIR/config.jsonc" "$BACKUP"
    printf 'Backed up existing config to %s\n' "$BACKUP"
fi

cp "$ROOT_DIR/config.jsonc" "$DEST_DIR/config.jsonc"

printf '\nInstalled to %s\n' "$DEST_DIR"
printf 'Run: fastfetch\n'
