#!/usr/bin/env bash
# Install the data-broker-removal skill into OpenCode, Claude Code, or Codex.
#
#   ./install.sh                 auto-detect installed hosts
#   ./install.sh opencode        OpenCode V2
#   ./install.sh claude          Claude Code
#   ./install.sh codex           Codex CLI / IDE
#   ./install.sh all             all three
#   ./install.sh uninstall [host|all]
#   ./install.sh --help
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
skill="data-broker-removal"

usage() {
  cat <<'EOF'
Install the data-broker-removal skill.

  ./install.sh                 detect installed hosts and install for each
  ./install.sh opencode        OpenCode V2
  ./install.sh claude          Claude Code
  ./install.sh codex           Codex CLI / IDE
  ./install.sh all             all three
  ./install.sh uninstall [host|all]
  ./install.sh --help

Environment overrides:
  XDG_CONFIG_HOME   OpenCode config root (default ~/.config)
  CLAUDE_CONFIG_DIR Claude Code config root (default ~/.claude)
  CODEX_SKILLS_DIR  Codex user skills dir (default ~/.agents/skills)

The campaign state in ~/.local/share/privacy-cleanup is never touched.
EOF
}

copy_skill() { # copy_skill <skills-dir>
  local dest="$1"
  mkdir -p "$dest"
  rm -rf "$dest/$skill"
  cp -R "$here/universal" "$dest/$skill"
}

install_opencode() {
  local dest="${XDG_CONFIG_HOME:-$HOME/.config}/opencode"
  copy_skill "$dest/skills"
  mkdir -p "$dest/commands"
  cp "$here/setups/opencode/commands/privacy-cleanup.md" "$dest/commands/"
  echo "OpenCode     $dest  ->  /privacy-cleanup"
}

install_claude() {
  local dest="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
  copy_skill "$dest/skills"
  mkdir -p "$dest/commands"
  cp "$here/setups/claude/commands/privacy-cleanup.md" "$dest/commands/"
  echo "Claude Code  $dest  ->  /privacy-cleanup"
}

install_codex() {
  local dest="${CODEX_SKILLS_DIR:-$HOME/.agents/skills}"
  copy_skill "$dest"
  mkdir -p "$dest/$skill/agents"
  cp "$here/setups/codex/agents/openai.yaml" "$dest/$skill/agents/"
  echo "Codex        $dest/$skill  ->  \$data-broker-removal"
}

uninstall_opencode() {
  local dest="${XDG_CONFIG_HOME:-$HOME/.config}/opencode"
  rm -rf "$dest/skills/$skill"
  rm -f "$dest/commands/privacy-cleanup.md"
  echo "Removed from OpenCode ($dest)"
}

uninstall_claude() {
  local dest="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
  rm -rf "$dest/skills/$skill"
  rm -f "$dest/commands/privacy-cleanup.md"
  echo "Removed from Claude Code ($dest)"
}

uninstall_codex() {
  local dest="${CODEX_SKILLS_DIR:-$HOME/.agents/skills}"
  rm -rf "$dest/$skill"
  echo "Removed from Codex ($dest/$skill)"
}

detect_and_install() {
  local found=0
  if [ -d "${XDG_CONFIG_HOME:-$HOME/.config}/opencode" ]; then
    install_opencode; found=1
  fi
  if [ -d "${CLAUDE_CONFIG_DIR:-$HOME/.claude}" ]; then
    install_claude; found=1
  fi
  if [ -d "$HOME/.agents" ] || [ -d "$HOME/.codex" ]; then
    install_codex; found=1
  fi
  if [ "$found" -eq 0 ]; then
    echo "No host config found; installing for all three."
    install_opencode
    install_claude
    install_codex
  fi
}

target="${1:-}"

case "$target" in
  ""|auto|detect)
    detect_and_install
    ;;
  opencode) install_opencode ;;
  claude) install_claude ;;
  codex) install_codex ;;
  all)
    install_opencode
    install_claude
    install_codex
    ;;
  uninstall)
    case "${2:-all}" in
      opencode) uninstall_opencode ;;
      claude) uninstall_claude ;;
      codex) uninstall_codex ;;
      all)
        uninstall_opencode
        uninstall_claude
        uninstall_codex
        ;;
      *) echo "Unknown host: ${2}" >&2; usage; exit 1 ;;
    esac
    echo "Campaign state in ~/.local/share/privacy-cleanup was left untouched."
    ;;
  -h|--help|help)
    usage
    ;;
  *)
    echo "Unknown target: $target" >&2
    usage
    exit 1
    ;;
esac
