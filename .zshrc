# Personal Zsh preferences. Oh My Zsh loads plugins when installed.
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"

typeset -U path fpath
path=("$HOME/.local/bin" $path "$HOME/go/bin")
[[ ! -r "$HOME/.cargo/env" ]] || source "$HOME/.cargo/env"
[[ ! -d "$HOME/.zsh/completions" ]] || fpath=("$HOME/.zsh/completions" $fpath)

plugins=(git fzf docker kubectl zsh-autosuggestions zsh-syntax-highlighting)
[[ ! -r "$ZSH/oh-my-zsh.sh" ]] || source "$ZSH/oh-my-zsh.sh"

export NVM_DIR="$HOME/.nvm"
[[ ! -s "$NVM_DIR/nvm.sh" ]] || source "$NVM_DIR/nvm.sh"
[[ ! -s "$NVM_DIR/bash_completion" ]] || source "$NVM_DIR/bash_completion"
[[ ! -r "$HOME/.fzf.zsh" ]] || source "$HOME/.fzf.zsh"

# Additional shortcuts override matching Oh My Zsh aliases.
if (( $+commands[kubectl] )); then
  [[ ! -r "$HOME/.kubectl_aliases" ]] || source "$HOME/.kubectl_aliases"
  kubectl() {
    print -r -- "+ kubectl $*" >&2
    command kubectl "$@"
  }
fi
if (( $+commands[kubectl-ate] )); then
  alias kate=kubectl-ate
  (( ! $+functions[compdef] )) || compdef kate=kubectl-ate
fi

alias pls='sudo'
HISTFILE="$HOME/.zsh_history"
HISTSIZE=1000000
SAVEHIST=1000000
setopt EXTENDED_HISTORY SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_REDUCE_BLANKS

# Optional machine/work additions, kept outside this repo.
[[ ! -r "$HOME/.zshrc.local" ]] || source "$HOME/.zshrc.local"
