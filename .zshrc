# ===============================
# Oh My Zsh + Plugins Setup
# ===============================

# Path to Oh My Zsh installation
export ZSH="$HOME/.oh-my-zsh"

# Theme (change if you like: agnoster, ys, bira, etc.)
ZSH_THEME="robbyrussell"

# Plugins
plugins=(
  git
  sudo
  zsh-autosuggestions
  zsh-syntax-highlighting
  zsh-completions
  fzf-tab
)

# Load Oh My Zsh
source $ZSH/oh-my-zsh.sh


# ===============================
# Keybindings
# ===============================
bindkey -e
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward
bindkey '^[w' kill-region


# ===============================
# History Settings
# ===============================
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups


# ===============================
# Completion Styling
# ===============================
autoload -Uz compinit && compinit
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' menu no


# ===============================
# fzf-tab Preview Settings
# ===============================
# Preview directory contents when completing "cd"
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color=auto $realpath'

# Preview directory contents when using zoxide
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color=auto $realpath'

# Preview file contents when completing files
zstyle ':fzf-tab:complete:*:*' fzf-preview '[[ -d $realpath ]] && ls --color=auto $realpath || bat --style=plain --color=always $realpath'


# ===============================
# Aliases
# ===============================
alias ls='ls --color=auto'
alias vim='nvim'
alias c='clear'
alias bat='batcat'   # In Ubuntu bat is installed as batcat


# ===============================
# Extra Integrations
# ===============================

# fzf integration (Ubuntu)
if [[ -f /usr/share/doc/fzf/examples/key-bindings.zsh ]]; then
  source /usr/share/doc/fzf/examples/key-bindings.zsh
fi

if [[ -f /usr/share/doc/fzf/examples/completion.zsh ]]; then
  source /usr/share/doc/fzf/examples/completion.zsh
fi


# zoxide integration
if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init --cmd cd zsh)"
fi

