# zsh-starter aliases. ~/.zshrc loads this file from the repo.
# An alias is a short name for a longer command. Run `alias` to list all of them,
# including the ones from the Oh My Zsh git plugin (gst, gco, gp, ...).

# Shell config
alias addalias='${EDITOR:-code} ~/.zshrc'   # open the zsh config in your editor
alias reload='source ~/.zshrc'              # apply config changes in this terminal
alias ohmyzsh='cd ~/.oh-my-zsh'

# Files
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias duh='du -sh * | sort -h'              # size of each item in this folder, largest last
(( $+commands[eza] )) && alias show='eza -l -a --icons=always --group-directories-first --group -m -M --git --git-repos'
(( $+commands[batcat] )) && alias cat='batcat'   # cat with syntax colours (Debian names bat "batcat")
(( $+commands[duf] )) && alias duf='duf --sort size'

# Git
alias gs='git status'
alias gf='git fetch --all --prune'
alias glf='gl && gf'                        # gl is "git pull" from the Oh My Zsh git plugin
alias gitlog='git log --reverse --abbrev-commit --decorate --format="%C(bold blue)%h%C(reset) - %C(bold cyan)%aD%C(reset) %C(bold green)(%ar)%C(reset)%C(auto)%d%C(reset)%n %C(white)%s%C(reset) %C(dim white)- %an%C(reset)"'
alias gitlog2='git log --graph --abbrev-commit --decorate --format="%C(bold blue)%h%C(reset) - %C(bold cyan)%aD%C(reset) %C(bold green)(%ar)%C(reset)%C(auto)%d%C(reset)%n %C(white)%s%C(reset) %C(dim white)- %an%C(reset)"'

# SSH
alias sshhome='cd ~/.ssh'
alias sshconfig='${EDITOR:-code} ~/.ssh/config'
alias gitconfig='${EDITOR:-code} ~/.gitconfig'

# Docker
alias docker_ls_dang='docker images -f dangling=true'
alias docker_rm_dang='docker images --quiet --filter=dangling=true | xargs --no-run-if-empty docker rmi'

# Node: install the newest LTS release and move the global packages to it
alias nvm-update-npm='nvm install --lts --reinstall-packages-from=default --latest-npm'

# apt (Debian and Ubuntu)
alias u='sudo apt update'
alias ug='sudo apt upgrade'
alias i='sudo apt install'
alias r='sudo apt remove'

# Desktop notification when a long command ends. Use: sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'
