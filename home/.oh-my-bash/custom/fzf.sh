# FuzzyFinder (fzf)
[ -f ~/.fzf.bash ] && source ~/.fzf.bash

eval "$(fzf --bash)"
export FZF_DEFAULT_OPTS='--height 40% --tmux bottom,40% --layout reverse --border top'
export FZF_CTRL_T_OPTS="--walker-skip .git,node_modules,target --preview 'bat -n --color=always {}' --bind 'ctrl-/:change-preview-window(down|hidden|)'"
export FZF_COMPLETION_OPTS='--border --info=inline'
