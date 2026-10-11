# Theme oh-my-zsh : <emoji> user:repertoire (branche) =>
# Un emoji different est tire dans la liste a chaque nouveau prompt.

setopt prompt_subst

# Liste d'emojis, a modifier librement
typeset -ga EMOJI_LIST=(
  # Fruits et legumes
  🍇 🍈 🍉 🍊 🍋 🍌 🍍 🥭 🍎 🍏 🍐 🍑 🍒 🍓 🫐 🥝 🍅 🫒 🥥
  🥑 🍆 🥔 🥕 🌽 🫑 🥒 🥬 🥦 🧄 🧅 🍄 🥜 🫘 🌰 🫚 🫛
  # Plats et boulangerie
  🍞 🥐 🥖 🫓 🥨 🥯 🥞 🧇 🧀 🍖 🍗 🥩 🥓 🍔 🍟 🍕 🌭 🥪 🌮 🌯 🫔 🥙 🧆
  🥚 🍳 🥘 🍲 🫕 🥣 🥗 🍿 🧈 🧂 🥫
  # Cuisine asiatique
  🍱 🍘 🍙 🍚 🍛 🍜 🍝 🍠 🍢 🍣 🍤 🍥 🥮 🍡 🥟 🥠 🥡
  # Fruits de mer
  🦀 🦞 🦐 🦑 🦪
  # Desserts et sucreries
  🍦 🍧 🍨 🍩 🍪 🎂 🍰 🧁 🥧 🍫 🍬 🍭 🍮 🍯
  # Boissons
  🍼 🥛 ☕ 🫖 🍵 🍶 🍾 🍷 🍸 🍹 🍺 🍻 🥂 🥃 🫗 🥤 🧋 🧃 🧉 🧊
  # Mammiferes
  🐵 🐒 🦍 🦧 🐶 🐕 🦮 🐩 🐺 🦊 🦝 🐱 🐈 🦁 🐯 🐅 🐆 🐴 🫎 🫏 🐎 🦄 🦓 🦌 🦬
  🐮 🐂 🐃 🐄 🐷 🐖 🐗 🐏 🐑 🐐 🐪 🐫 🦙 🦒 🐘 🦣 🦏 🦛 🐭 🐁 🐀 🐹 🐰 🐇
  🦫 🦔 🦇 🐻 🐨 🐼 🦥 🦦 🦨 🦘 🦡
  # Oiseaux
  🦃 🐔 🐓 🐣 🐤 🐥 🐦 🐧 🦅 🦆 🦢 🦉 🦤 🪶 🦩 🦚 🦜 🪽 🪿
  # Reptiles et amphibiens
  🐸 🐊 🐢 🦎 🐍 🐲 🐉 🦕 🦖
  # Vie marine
  🐳 🐋 🐬 🦭 🐟 🐠 🐡 🦈 🐙 🐚 🪸
  # Insectes et autres
  🐌 🦋 🐛 🐜 🐝 🪲 🐞 🦗 🪳 🦂 🦟 🪰 🪱
  # Plantes et fleurs
  💐 🌸 💮 🌹 🥀 🌺 🌻 🌼 🌷 🪻 🪷 🌱 🪴 🌲 🌳 🌴 🌵 🌾 🌿 🍀 🍁 🍂 🍃
  # Instruments de musique
  🎹 🥁 🪘 🪇 🎷 🎺 🎸 🪕 🎻 🪈 🪗
)
typeset -gi _EMOJI_LAST=0
typeset -g _EMOJI_CURRENT=""

# Tire un emoji au hasard, different du precedent
_emoji_pick() {
  local n=${#EMOJI_LIST} i
  i=$(( RANDOM % n + 1 ))
  while (( n > 1 && i == _EMOJI_LAST )); do
    i=$(( RANDOM % n + 1 ))
  done
  _EMOJI_LAST=$i
  _EMOJI_CURRENT=${EMOJI_LIST[$i]}
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _emoji_pick

# Branche git via la fonction git_prompt_info d'oh-my-zsh
ZSH_THEME_GIT_PROMPT_PREFIX=" %F{yellow}("
ZSH_THEME_GIT_PROMPT_SUFFIX="%F{yellow})%f"
# Statut : ✗ rouge si des modifications non commitees, ✓ vert sinon
ZSH_THEME_GIT_PROMPT_DIRTY=" %F{red}✗"
ZSH_THEME_GIT_PROMPT_CLEAN=" %F{green}✓"

# %n = user, %1~ = nom du repertoire courant (utiliser %~ pour le chemin complet)
PROMPT='%F{green}%n%f:%F{blue}%1~%f$(git_prompt_info) ${_EMOJI_CURRENT} > '
