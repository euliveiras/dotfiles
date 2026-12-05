#!/usr/bin/env bash
set -euo pipefail

[[ $(uname -s) == Darwin ]] || { echo 'Este instalador requer macOS.' >&2; exit 1; }
for service in yabai skhd AeroSpace; do
  if pgrep -x "$service" >/dev/null; then
    echo "Encerre $service e desative seu início automático antes de instalar." >&2
    exit 1
  fi
done
if pgrep -x Rectangle >/dev/null; then
  echo 'Encerre o Rectangle pelo menu antes de instalar.' >&2
  exit 1
fi

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
init="$HOME/.hammerspoon/init.lua"
source_init="$repo/hammerspoon/init.lua"
profile="$repo/rectangle/RectangleConfig.json"
pending="$HOME/Library/Application Support/Rectangle/RectangleConfig.json"

# O Rectangle consome e renomeia este arquivo na próxima abertura.
if [[ -L "$pending" || ( -e "$pending" && ! -f "$pending" ) ]]; then
  echo "Destino de importação inesperado: $pending" >&2
  exit 1
fi
if [[ -f "$pending" ]] && ! cmp -s "$profile" "$pending"; then
  echo "Já há outra importação pendente: $pending" >&2
  exit 1
fi
if [[ -d "$init" ]]; then
  echo "Esperado um arquivo, não um diretório: $init" >&2
  exit 1
fi

umask 077
backups="$HOME/.local/share/dotfiles-backups"
mkdir -p "$backups" "$(dirname "$init")" "$(dirname "$pending")"
backup="$(mktemp -d "$backups/windows.XXXXXX")"
printf 'Backup: %s\n' "$backup"
if defaults read com.knollsoft.Rectangle >/dev/null 2>&1; then
  defaults export com.knollsoft.Rectangle "$backup/Rectangle.plist"
fi
if [[ ! -L "$init" || $(readlink "$init") != "$source_init" ]]; then
  if [[ -e "$init" || -L "$init" ]]; then mv "$init" "$backup/init.lua"; fi
  ln -s "$source_init" "$init"
fi
if [[ ! -f "$pending" ]]; then cp "$profile" "$pending"; fi
printf '%s\n' 'Abra Rectangle e Hammerspoon. Se Hammerspoon já estiver aberto, use Reload Config.'
