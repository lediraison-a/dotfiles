# my dotfiles

- firefox
- alacritty
- tmux
- hyprland
- noctalia
- gtk 3.0 & gtk 4.0
- pcmanfm
- oh my zsh theme

## Thème : GitHub Dark

| Rôle | Couleur |
|---|---|
| Surface | `#0d1117` |
| Surface variant | `#161b22` |
| Hover | `#21262d` |
| Outline | `#30363d` |
| Shadow | `#010409` |
| On surface | `#e6edf3` |
| On surface variant | `#7d8590` |
| Primary | `#58a6ff` |
| Secondary | `#595959` |
| Tertiary | `#3fb950` |
| Error | `#f85149` |
| Sélection | `#264f78` |

### Terminal

| | Normal | Bright |
|---|---|---|
| black | `#484f58` | `#6e7681` |
| red | `#ff7b72` | `#ffa198` |
| green | `#3fb950` | `#56d364` |
| yellow | `#d29922` | `#e3b341` |
| blue | `#58a6ff` | `#79c0ff` |
| magenta | `#bc8cff` | `#d2a8ff` |
| cyan | `#39c5cf` | `#56d4dd` |
| white | `#b1bac4` | `#f0f6fc` |

## Installation

Prérequis : `stow`, `oh-my-zsh`.

```sh
stow -n -v hypr noctalia gtk alacritty tmux pcmanfm mythemezsh  # simulation
./install.sh
```

`install.sh` déplace les fichiers existants qui gênent vers `backup/`, puis lie tous les paquets avec `stow`. Il lie aussi `user.js` et `chrome` dans le profil Firefox par défaut (Firefox doit être fermé), et règle `ZSH_THEME="mythemezsh"` dans `~/.zshrc`.

Ensuite :

- GTK : `noctalia.css` est généré par Noctalia et n'est pas versionné. Relancer Noctalia pour le régénérer si besoin.
- PCManFM, Noctalia : après un changement de réglage dans l'interface, vérifier que le lien n'a pas été remplacé par un fichier réel (`ls -l`).
