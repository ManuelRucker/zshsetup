# History
unset HISTFILE
SAVEHIST=0

# Aliases
alias ll='ls -lah'
alias ..='cd ..'
alias c='clear'
alias update='sudo apt update && sudo apt upgrade'
alias rzi='find . -name "*Zone.Identifier" -type f -delete'

# Prompt
autoload -Uz vcs_info
zstyle ':vcs_info:*' enable git
precmd () { vcs_info }
setopt prompt_subst

PROMPT='%(?..→%S%?%s )%(1j.(%j) .)!%! %F{green}%~%f%F{blue}${vcs_info_msg_0_}%f %# '
zstyle ':vcs_info:git:*' formats ' (%b)' actionformats ' (%%S%a%%s-%b)'

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
