_PROXY_DEFAULT="http://127.0.0.1:10808"
_PROXY_NO_PROXY="localhost,127.0.0.1,::1,.ir,*.ir"

# Clear all proxy environment variables
custom_unsetproxy() {
    unset HTTP_PROXY HTTPS_PROXY ALL_PROXY NO_PROXY
    unset http_proxy https_proxy all_proxy no_proxy
}

# Clear previous configuration and apply new proxy
custom_setproxy() {
    local proxy="${1:-$_PROXY_DEFAULT}"

    # Always reset first
    custom_unsetproxy

    # Apply new configuration
    export HTTP_PROXY="$proxy"
    export HTTPS_PROXY="$proxy"
    export ALL_PROXY="$proxy"

    export http_proxy="$proxy"
    export https_proxy="$proxy"
    export all_proxy="$proxy"

    export NO_PROXY="$_PROXY_NO_PROXY"
    export no_proxy="$NO_PROXY"

    echo "Proxy enabled: $proxy"
}
