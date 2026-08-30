#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

BRIDGE="$ROOT/caelestia-waffle-mode"
WAFFLE_SOURCE="$ROOT/files/quickshell/krosswaffle"

BIN_DIR="${XDG_BIN_HOME:-$HOME/.local/bin}"
BIN="$BIN_DIR/caelestia-waffle-mode"

CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
QUICKSHELL_DIR="$CONFIG_DIR/quickshell"
WAFFLE="$QUICKSHELL_DIR/krosswaffle"

HYPR="$HOME/.config/caelestia/hypr-user.lua"

die() {
    echo "Error: $*" >&2
    exit 1
}

echo "Installing Caelestia Waffle Bridge..."

command -v bash >/dev/null 2>&1 || die "bash not found"
command -v python3 >/dev/null 2>&1 || die "python3 not found"
command -v qs >/dev/null 2>&1 || die "quickshell not found"
command -v hyprctl >/dev/null 2>&1 || die "hyprctl not found"
command -v caelestia >/dev/null 2>&1 || die "caelestia not found"

[ -f "$BRIDGE" ] || die "Bridge script not found"
[ -f "$WAFFLE_SOURCE/shell.qml" ] || die "Waffle files not found"
[ -f "$HYPR" ] || die "hypr-user.lua not found"

bash -n "$BRIDGE" || die "Bridge script has syntax errors"

BACKUP_DIR="$HOME/.local/state/caelestia-waffle-bridge/backups/$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP_DIR"

[ -f "$BIN" ] && cp "$BIN" "$BACKUP_DIR/caelestia-waffle-mode"
cp "$HYPR" "$BACKUP_DIR/hypr-user.lua"

mkdir -p "$BIN_DIR"
mkdir -p "$QUICKSHELL_DIR"

install -m 755 "$BRIDGE" "$BIN"

rm -rf "$WAFFLE"
cp -a "$WAFFLE_SOURCE" "$WAFFLE"

python3 - "$HYPR" <<'PY'
from pathlib import Path
import sys

path = Path(sys.argv[1])
text = path.read_text()

begin = "-- BEGIN CAELESTIA WAFFLE BRIDGE"
end = "-- END CAELESTIA WAFFLE BRIDGE"

bridge = """-- BEGIN CAELESTIA WAFFLE BRIDGE
hl.bind(
    "CTRL + SUPER + W",
    hl.dsp.exec_cmd("$HOME/.local/bin/caelestia-waffle-mode toggle"),
    { description = "Shell: Caelestia / Waffle" }
)

hl.bind(
    "CTRL + ESCAPE",
    hl.dsp.exec_cmd("$HOME/.local/bin/caelestia-waffle-mode start-menu"),
    { description = "Waffle: Start menu" }
)

hl.layer_rule({
    match = { namespace = "quickshell:wNotificationCenter" },
    no_anim = true
})

hl.layer_rule({
    match = { namespace = "quickshell:wOnScreenDisplay" },
    no_anim = true
})

hl.layer_rule({
    match = { namespace = "quickshell:wStartMenu" },
    no_anim = true
})

hl.layer_rule({
    match = { namespace = "quickshell:wTaskView" },
    no_anim = true,
    ignore_alpha = 0
})

hl.exec_cmd("$HOME/.local/bin/caelestia-waffle-mode restore")
-- END CAELESTIA WAFFLE BRIDGE
"""

start = text.find(begin)
finish = text.find(end)

if start != -1 and finish != -1 and finish >= start:
    finish += len(end)
    text = text[:start] + bridge + text[finish:]
else:
    if text and not text.endswith("\n"):
        text += "\n"
    text += "\n" + bridge

path.write_text(text)
PY

bash -n "$BIN" || die "Installed bridge is invalid"

hyprctl reload >/dev/null 2>&1 || true

echo "Done."
