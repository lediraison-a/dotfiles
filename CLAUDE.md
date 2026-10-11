# Dotfiles

## Consignes pour Claude Code

- Vérifie l'état réel de la machine (`ls -l`, `stow -n -v`) avant toute action.
- Ne devine pas les API, options ou noms de propriétés. Lis le code ou la doc avant d'affirmer (en particulier la syntaxe Lua de Hyprland 0.56 et les noms de nœuds CSS GTK).
- Ne modifie des fichiers que dans `~/dotfiles`. Ne touche jamais aux confs utilisées par le système (`~/.config`, `~/.tmux.conf`, profil Firefox, etc.) : lecture seule. Les étapes qui agissent hors du dépôt (`stow`) ne se font que sur demande explicite.
- Ne lance jamais `install.sh` : c'est à l'utilisateur de le faire.
- Ne versionne aucun secret. Demande avant toute suppression ou écrasement de fichier.
- Réponds en français, sans emojis ni tirets cadratins.
- Sois concis, dans les réponses comme dans les fichiers : pas de commentaires explicatifs superflus.

## Contexte

- Arch Linux, session Hyprland 0.56.x configurée en Lua, shell Noctalia (Quickshell/QML) avec palette GitHub Dark.
- Applis : Alacritty, tmux, PCManFM (GTK3), Firefox, applis GTK4, thème zsh pour oh-my-zsh.

## Structure

Un paquet Stow par application, chaque dossier reproduit l'arborescence de `$HOME`.

```
alacritty/.config/alacritty/alacritty.toml
gtk/.config/gtk-3.0/{gtk.css,settings.ini,transparency.css}
gtk/.config/gtk-4.0/{gtk.css,gtk-dark.css,settings.ini,transparency.css}
hypr/.config/hypr/hyprland.lua
mythemezsh/.oh-my-zsh/custom/themes/mythemezsh.zsh-theme
noctalia/.config/noctalia/config.toml
noctalia/.config/noctalia/palettes/GithubDark.json
pcmanfm/.config/pcmanfm/default/pcmanfm.conf
pcmanfm/.config/libfm/libfm.conf
tmux/.tmux.conf
firefox/user.js
firefox/chrome/{userChrome.css,userContent.css}
install.sh
```

- `install.sh` déplace les fichiers existants gênants vers `backup/` (ignoré par Git), lance `stow` sur tous les paquets sauf Firefox, puis lie `user.js` et `chrome` dans le profil Firefox par défaut (Firefox fermé), puis règle `ZSH_THEME="mythemezsh"` dans `~/.zshrc`.
- Simuler d'abord : `stow -n -v hypr noctalia gtk alacritty tmux pcmanfm mythemezsh`.

## Points techniques

### Noctalia
- `~/.local/state/noctalia/settings.toml` (écrit par l'interface) prend le dessus sur `~/.config/noctalia/`.
- Validation : `noctalia config validate`.

### GTK
- `noctalia.css` est généré par Noctalia et n'est pas versionné.
- Les `gtk.css` / `gtk-dark.css` du dépôt contiennent seulement `@import url("noctalia.css");` puis `@import url("transparency.css");`. Les règles personnelles vont dans `transparency.css`.
- Surveiller les `Theme parser error` avec `GTK_DEBUG=interactive`.

### Blur sur les applis GTK4
- GTK4 récent n'active plus le blur par défaut (protocole `ext-background-effect-v1`, discussion Hyprland #16507).
- Contournement validé en ligne de commande : `GDK_WAYLAND_DISABLE=ext_background_effect_manager_v1 file-roller`.
- Le bloc blur de `hyprland.lua` est correct ; la règle de calque Noctalia ne vise que les surfaces `noctalia-*`.

### PCManFM
- Les réglages modifiés dans l'interface peuvent remplacer le lien symbolique par un fichier réel : vérifier avec `ls -l`.

### Firefox
- Marque-pages, mots de passe, historique, extensions : Firefox Sync, pas Git.
- Dans le dépôt : `user.js`, `chrome/userChrome.css`, `chrome/userContent.css`.
- Ne jamais versionner : `logins.json`, `key4.db`, cookies, `places.sqlite`, sessions.

## Problèmes ouverts

- Dialogue de fichiers du portail GTK : l'en-tête est réglé, mais la sidebar (`placessidebar`) reste plus sombre. Nœud responsable non identifié. Version de GTK du portail inconnue (`ldd /usr/lib/xdg-desktop-portal-gtk | grep -i gtk`), ce qui détermine quel fichier CSS est lu.
- `GDK_WAYLAND_DISABLE=ext_background_effect_manager_v1` n'est pas encore permanent : copier le format des variables d'environnement de `hyprland.lua`.
