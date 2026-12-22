# Kubernetes & related CLIs
alias k='kubectl'
alias kctx='kubectx'
# kubectl completion is enabled via Oh My Bash completions=(...)
# source <(kubectl completion bash)
complete -o default -F __start_kubectl k
complete -F _kube_contexts kubectx kctx

# ArgoCD
source <(argocd completion bash)
# Argo Workflow
# source <(argo completion bash)

# Iximiuz
source <(labctl completion bash)

# Merge all ~/.kube/*.y(a)ml files into ~/.kube/config
kube_config_gen() {
	mapfile -t KUBE_CONFIGS < <(find "${HOME}/.kube" -maxdepth 1 -type f -regex ".*.y[a]?ml")
	local KUBE_CONFIG=$(IFS=:; echo "${KUBE_CONFIGS[*]}")
	rm "${HOME}/.kube/config"
	KUBECONFIG=${KUBE_CONFIG} kubectl config view --merge --flatten > "${HOME}/.kube/config"
	chmod +600 "${HOME}/.kube/config"
}
