#!/usr/bin/env bash
# Install zsh-starter on Debian or Ubuntu: zsh, Oh My Zsh, Powerlevel10k, plugins, fzf, atuin, nvm,
# the JetBrainsMono Nerd Font, and symlinks from ~ to this repo.
# Safe to run again: each step skips what is already there.
set -euo pipefail
repo="$(cd "$(dirname "$0")" && pwd)"
sudo=$( ((EUID)) && echo sudo || true)

command -v apt-get >/dev/null || { echo "install.sh supports Debian and Ubuntu (apt) only." >&2; exit 1; }
$sudo apt-get update -qq
$sudo apt-get install -y zsh git curl xz-utils fontconfig
$sudo apt-get install -y eza bat || echo "WARN: eza or bat is not in your apt sources. The show and cat aliases stay off."

# Clone a repo, or update a clone that is already there. A failed update warns and goes on.
clone() {
  if [[ -d $2/.git ]]; then
    git -C "$2" pull -q --ff-only || echo "WARN: could not update $2. Run git -C $2 status to see why."
  elif [[ ! -d $2 ]]; then
    git clone --depth=1 "$1" "$2"
  fi
}

# Oh My Zsh: no shell switch, keep ~/.zshrc (the symlink comes last)
[[ -d ~/.oh-my-zsh ]] ||
  RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

c=~/.oh-my-zsh/custom
clone https://github.com/romkatv/powerlevel10k.git "$c/themes/powerlevel10k"
clone https://github.com/zsh-users/zsh-autosuggestions "$c/plugins/zsh-autosuggestions"
clone https://github.com/zsh-users/zsh-syntax-highlighting "$c/plugins/zsh-syntax-highlighting"
clone https://github.com/zsh-users/zsh-completions "$c/plugins/zsh-completions"
clone https://github.com/Aloxaf/fzf-tab "$c/plugins/fzf-tab"
clone https://github.com/MichaelAquilina/zsh-you-should-use "$c/plugins/you-should-use"

# fzf: binary only, zshrc sets up the key bindings
clone https://github.com/junegunn/fzf.git ~/.fzf
~/.fzf/install --bin

# atuin
[[ -x ~/.atuin/bin/atuin ]] || curl --proto '=https' --tlsv1.2 -LsSf https://setup.atuin.sh | sh

# nvm, at its newest release tag
if [[ ! -d ~/.nvm ]]; then
  git clone https://github.com/nvm-sh/nvm.git ~/.nvm
  git -C ~/.nvm checkout -q "$(git -C ~/.nvm describe --abbrev=0 --tags --match 'v[0-9]*' "$(git -C ~/.nvm rev-list --tags --max-count=1)")"
fi

# JetBrainsMono Nerd Font: the prompt icons need it
if [[ -z $(fc-list "JetBrainsMono Nerd Font") ]]; then
  mkdir -p ~/.local/share/fonts/JetBrainsMono
  curl -fsSL https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz |
    tar -xJ -C ~/.local/share/fonts/JetBrainsMono
  fc-cache -f
fi

# Symlinks last, so no installer above can change the repo files. A real file is kept as <file>.bak.<time>.
link() {
  [[ -e $2 && ! -L $2 ]] && mv "$2" "$2.bak.$(date +%s)"
  ln -sfn "$1" "$2"
}
link "$repo/zsh/zshrc" ~/.zshrc
link "$repo/zsh/zshenv" ~/.zshenv
link "$repo/zsh/p10k.zsh" ~/.p10k.zsh

[[ -e ~/.zshrc.local ]] || cp "$repo/zshrc.local.example" ~/.zshrc.local
[[ -e ~/.secrets.zsh ]] || install -m 600 /dev/null ~/.secrets.zsh

git -C "$repo" config core.hooksPath .githooks

# chsh through sudo: plain chsh asks for the user's password, sudo already has its ticket from apt
[[ $(getent passwd "$(id -un)" | cut -d: -f7) == */zsh ]] || $sudo chsh -s "$(command -v zsh)" "$(id -un)"

cat <<'EOF'
Done. Next steps:
  1. Set your terminal font to "JetBrainsMono Nerd Font".
  2. Log out and log in again (zsh is now your login shell).
  3. Install Node if you need it: nvm install --lts
EOF
