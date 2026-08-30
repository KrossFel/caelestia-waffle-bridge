#!/usr/bin/env bash
set -euo pipefail

BIN="$HOME/.local/bin/caelestia-waffle-mode"
HYPR="$HOME/.config/caelestia/hypr-user.lua"

CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
WAFFLE="$CONFIG_DIR/quickshell/krosswaffle"

BEGIN="-- BEGIN CAELESTIA WAFFLE BRIDGE"
END="-- END CAELESTIA WAFFLE BRIDGE"

die() {
    echo "Error: $*" >&2
    exit 1
}

echo "Uninstalling Caelestia Waffle Bridge..."

if [ -f "$HYPR" ]; then
    BACKUP_DIR="$HOME/.local/state/caelestia-waffle-bridge/backups/uninstall-$(date +%Y%m%d-%H%M%S)"
    mkdir -p "$BACKUP_DIR"

    cp "$HYPR" "$BACKUP_DIR/hypr-user.lua"

    if [ -f "$BIN" ]; then
        cp "$BIN" "$BACKUP_DIR/caelestia-waffle-mode"
    fi
else
    die "hypr-user.lua not found"
fi

python3 - "$HYPR" <<'PY'
from pathlib import Path
import sys

path = Path(sys.argv[1])
text = path.read_text()

begin = "-- BEGIN CAELESTIA WAFFLE BRIDGE"
end = "-- END CAELESTIA WAFFLE BRIDGE"

start = text.find(begin)
finish = text.find(end)

if start == -1 and finish == -1:
    pass
elif start == -1 or finish == -1 or finish < start:
    raise SystemExit("Bridge markers are incomplete.")
else:
    finish += len(end)
    text = text[:start].rstrip() + text[finish:]
    if text and not text.endswith("\n"):
        text += "\n"
    path.write_text(text)
PY

rm -f "$BIN"
rm -rf "$WAFFLE"

hyprctl reload >/dev/null 2>&1 || true

echo "Done."
