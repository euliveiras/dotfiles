#!/usr/bin/env bash
set -euo pipefail
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
home="${HOME:?}"
backup=""
install_link() {
  local source="$repo/$1" dest="$home/$2"
  test -f "$source"
  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$source" ]; then
    printf 'Já configurado: %s\n' "$dest"
    return
  fi
  mkdir -p "$(dirname "$dest")"
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    if [ -z "$backup" ]; then
      umask 077
      mkdir -p "$home/.local/share/dotfiles-backups"
      backup="$(mktemp -d "$home/.local/share/dotfiles-backups/agents.XXXXXX")"
    fi
    mkdir -p "$backup/$(dirname "$2")"
    mv "$dest" "$backup/$2"
    printf 'Backup: %s\n' "$backup/$2"
  fi
  ln -s "$source" "$dest"
  printf 'Configurado: %s\n' "$dest"
}
install_link coding/CODING_STANDARDS.md .config/ai/CODING_STANDARDS.md
install_link coding/WORK_ITEM_STANDARDS.md .config/ai/WORK_ITEM_STANDARDS.md
install_link coding/COMMUNICATION_STANDARDS.md .config/ai/COMMUNICATION_STANDARDS.md
install_link coding/AGENTS.md .config/ai/AGENTS.md
install_link codex/AGENTS.md .codex/AGENTS.md
install_link opencode/AGENTS.md .config/opencode/AGENTS.md
install_link claude/CLAUDE.md .claude/CLAUDE.md
install_link omp/RULES.md .omp/agent/RULES.md
# Compatibilidade com instalações que já usavam o caminho na home.
if [ -e "$home/CODING_STANDARDS.md" ] || [ -L "$home/CODING_STANDARDS.md" ]; then
  install_link coding/CODING_STANDARDS.md CODING_STANDARDS.md
fi
