# Opt-in Kubernetes shortcuts. Source from ~/.zshrc.local on machines that use k8s:
#   source ~/.config/zsh/kubernetes.zsh
(( $+commands[kubectl] )) || return 0

# Oh My Zsh kubectl aliases and completion.
[[ ! -r "$ZSH/plugins/kubectl/kubectl.plugin.zsh" ]] || source "$ZSH/plugins/kubectl/kubectl.plugin.zsh"

# Additional shortcuts override matching Oh My Zsh aliases.
[[ ! -r "$HOME/.kubectl_aliases" ]] || source "$HOME/.kubectl_aliases"
kubectl() {
  print -r -- "+ kubectl $*" >&2
  command kubectl "$@"
}

if (( $+commands[kubectl-ate] )); then
  alias kate=kubectl-ate
  (( ! $+functions[compdef] )) || compdef kate=kubectl-ate
fi
