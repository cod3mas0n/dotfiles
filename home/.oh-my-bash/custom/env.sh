# History and shell options
HISTCONTROL=ignoredups:ignorespace
shopt -s histappend
HISTSIZE=1000
HISTFILESIZE=2000
shopt -s checkwinsize

# Preferred editor
export EDITOR="vim"

# Tool binary paths
GO_BINARIES_PATH="/usr/local/go/bin:${HOME}/go/bin"
RUST_BINARIES_PATH="${HOME}/.cargo/bin"
[ -f "${HOME}/.cargo/env" ] && source "${HOME}/.cargo/env"
IXIMIUZ_LABS_BINARIES_PATH="${HOME}/.iximiuz/labctl/bin"
AI_AGENTS_BINARIES_PATH="${HOME}/.opencode/bin"

export PATH="${HOME}/.local/bin:${RUST_BINARIES_PATH}:${GO_BINARIES_PATH}:${IXIMIUZ_LABS_BINARIES_PATH}:${AI_AGENTS_BINARIES_PATH}:${PATH}"

# Go Proxy
# export GO111MODULE=on
# export GOPROXY=https://goproxy.cn
