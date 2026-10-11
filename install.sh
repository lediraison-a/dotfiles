#!/bin/sh
set -eu

cd "$(dirname "$0")"
PKGS="hypr noctalia gtk alacritty tmux pcmanfm mythemezsh"
BACKUP="$PWD/backup"

log() { printf '[install] %s\n' "$*"; }

log "Sauvegarde des fichiers existants"
for p in $PKGS; do
  (cd "$p" && find . -type f) | while read -r f; do
    rel=${f#./}
    t=~/"$rel"
    if [ -e "$t" ] && [ ! -L "$t" ]; then
      mkdir -p "$BACKUP/$(dirname "$rel")"
      mv "$t" "$BACKUP/$rel"
      log "  sauvegardé : $t -> $BACKUP/$rel"
    fi
  done
done

log "Stow : $PKGS"
stow -v $PKGS

FF=~/.mozilla/firefox
if [ -f "$FF/profiles.ini" ]; then
  pgrep -x firefox >/dev/null && { echo "[install] Firefox est ouvert, fermez-le puis relancez." >&2; exit 1; }
  PROFILE="$FF/$(awk -F= '/^\[Install/{f=1} f && /^Default=/{print $2; exit}' "$FF/profiles.ini")"
  log "Firefox : profil $PROFILE"
  for f in user.js chrome; do
    if [ -e "$PROFILE/$f" ] && [ ! -L "$PROFILE/$f" ]; then
      mkdir -p "$BACKUP/firefox"
      mv "$PROFILE/$f" "$BACKUP/firefox/$f"
      log "  sauvegardé : $PROFILE/$f -> $BACKUP/firefox/$f"
    fi
    ln -sfn "$PWD/firefox/$f" "$PROFILE/$f"
    log "  lié : $PROFILE/$f"
  done
else
  log "Firefox : profiles.ini introuvable, ignoré"
fi

if [ -f ~/.zshrc ]; then
  sed -i 's/^ZSH_THEME=.*/ZSH_THEME="mythemezsh"/' ~/.zshrc
  log "Zsh : ZSH_THEME=\"mythemezsh\" dans ~/.zshrc"
else
  log "Zsh : ~/.zshrc introuvable, ignoré"
fi

log "Terminé"
