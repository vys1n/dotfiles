# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# oh-my-zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"

plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh
source /usr/share/fzf/key-bindings.zsh
source /usr/share/fzf/completion.zsh

setopt HIST_VERIFY
setopt HIST_REDUCE_BLANKS
setopt HIST_IGNORE_DUPS

zstyle ':omz:update' mode auto
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

bindkey -s '^F' '~/Code/scripts/tmux-sessionizer.sh\n'

LS_COLORS="di=01;36:ln=01;35:ex=01;32:so=01;33:pi=33:bd=33:cd=33:or=01;31:mi=01;31:"
LS_COLORS+="ow=01;36:tw=01;36:st=01;36:"

# Archives
LS_COLORS+="*.tar=01;31:*.tgz=01;31:*.gz=01;31:*.zip=01;31:*.7z=01;31:*.rar=01;31:"

# Images
LS_COLORS+="*.jpg=01;35:*.jpeg=01;35:*.png=01;35:*.gif=01;35:*.svg=01;35:"

# Video
LS_COLORS+="*.mp4=01;35:*.mkv=01;35:*.webm=01;35:*.avi=01;35:"

export LS_COLORS

alias vi="nvim"

alias ll="ls -AvlF"
alias l="ls -lv"

alias ..="cd .."
alias ...="cd ../.."

alias ta="tmux attach"
alias e="exit"

alias vifzf='nvim $(fzf --preview="bat --color=always {}")'
alias battery='upower -i /org/freedesktop/UPower/devices/battery_BAT0'

alias py="python3"
alias python="python3"

# User local bin
export PATH="$HOME/.local/bin:$PATH"

# System local bin (kept last for priority balance)
export PATH="/usr/local/bin:$PATH"

. "$HOME/.local/share/../bin/env"
source ~/powerlevel10k/powerlevel10k.zsh-theme

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
