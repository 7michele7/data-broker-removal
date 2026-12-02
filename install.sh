#!/usr/bin/env bash
# Install the data-broker-removal skill and the /privacy-cleanup command
# into the user's OpenCode V2 config.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
dest="${XDG_CONFIG_HOME:-$HOME/.config}/opencode"

if [[ "${1:-}" == "--uninstall" ]]; then
  rm -rf "$dest/skills/data-broker-removal"
  rm -f "$dest/commands/privacy-cleanup.md"
  echo "Removed the skill and command from $dest"
  echo "Your campaign state in ~/.local/share/privacy-cleanup was left untouched."
  exit 0
fi

mkdir -p "$dest/skills" "$dest/commands"
rm -rf "$dest/skills/data-broker-removal"
cp -R "$here/skills/data-broker-removal" "$dest/skills/"
cp "$here/commands/privacy-cleanup.md" "$dest/commands/"

echo "Installed to $dest"
echo "In OpenCode, run: /privacy-cleanup"
echo "No restart needed; use /reload if the command does not appear."
