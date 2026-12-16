# Personal Zsh preferences. Oh My Zsh loads plugins when installed.

# Powerlevel10k instant prompt. Keep close to the top; anything that may need
# console input (password prompts, [y/n] confirmations) must go above this.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export ZSH="$HOME/.oh-my-zsh"
# Powerlevel10k when installed in Oh My Zsh's custom themes, otherwise the default.
if [[ -d "${ZSH_CUSTOM:-$ZSH/custom}/themes/powerlevel10k" ]]; then
  ZSH_THEME="powerlevel10k/powerlevel10k"
else
  ZSH_THEME="robbyrussell"
fi

typeset -U path fpath
path=("$HOME/.local/bin" $path "$HOME/go/bin")
[[ ! -r "$HOME/.cargo/env" ]] || source "$HOME/.cargo/env"
[[ ! -d "$HOME/.zsh/completions" ]] || fpath=("$HOME/.zsh/completions" $fpath)

# fzf-tab, zsh-autosuggestions, zsh-syntax-highlighting and
# zsh-history-substring-search are cloned into $ZSH_CUSTOM/plugins.
# zsh-syntax-highlighting must load before zsh-history-substring-search.
plugins=(git fzf docker web-search fzf-tab zsh-autosuggestions zsh-syntax-highlighting zsh-history-substring-search)
[[ ! -r "$ZSH/oh-my-zsh.sh" ]] || source "$ZSH/oh-my-zsh.sh"

if (( $+widgets[history-substring-search-up] )); then
  bindkey '^[[A' history-substring-search-up
  bindkey '^[[B' history-substring-search-down
fi

export NVM_DIR="$HOME/.nvm"
[[ ! -s "$NVM_DIR/nvm.sh" ]] || source "$NVM_DIR/nvm.sh"
[[ ! -s "$NVM_DIR/bash_completion" ]] || source "$NVM_DIR/bash_completion"
[[ ! -r "$HOME/.fzf.zsh" ]] || source "$HOME/.fzf.zsh"
export FZF_DEFAULT_OPTS='--height=40% --preview="cat {}" --preview-window=right:60%:wrap'

alias pls='sudo'
HISTFILE="$HOME/.zsh_history"
HISTSIZE=1000000
SAVEHIST=1000000
setopt EXTENDED_HISTORY SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_REDUCE_BLANKS

# To customize the prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -r "$HOME/.p10k.zsh" ]] || source "$HOME/.p10k.zsh"

# Optional machine/work additions, kept outside this repo. For Kubernetes
# shortcuts, add `source ~/.config/zsh/kubernetes.zsh` there.
[[ ! -r "$HOME/.zshrc.local" ]] || source "$HOME/.zshrc.local"
