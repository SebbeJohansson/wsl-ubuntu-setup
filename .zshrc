# Path
export PATH="$HOME/.local/bin:$PATH"
export PATH=$HOME/.opencode/bin:$PATH
export PATH="$PATH:$HOME/.local/kitty.app/bin"

# Prompt showing current directory
PROMPT='%F{cyan}%~%f %# '

# Enable completion system
autoload -Uz compinit
compinit

# Tab completion options
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# History
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY

# Aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias ls='ls -a --color=auto'

# peon-ping quick controls
alias peon="bash $HOME/.claude/hooks/peon-ping/peon.sh"
[ -f $HOME/.claude/hooks/peon-ping/completions.bash ] && source $HOME/.claude/hooks/peon-ping/completions.bash

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# nvm
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# Initialize zoxide
eval "$(zoxide init zsh)"

# Function to update terminal title and working directory
update_terminal_title() {
  echo -ne "\033]0;${PWD/#$HOME/~}\007"
  echo -ne "\033]7;file://$(hostname)${PWD}\033\\"
}

# Update before each prompt
precmd() {
  update_terminal_title
}

# Update when changing directories
chpwd() {
  update_terminal_title
}

update_terminal_title

# Force a prompt to display immediately (triggers precmd)
zle-line-init() { update_terminal_title }
zle -N zle-line-init
