#!/usr/bin/env bash

set -Eeuf -o pipefail
set -o noclobber
set -o noglob

# ---
# @description Prints a fatal error message and exits.
# @arg $1 Error message string.
# @arg $2 Optional exit code (defaults to 1).
# ---
die() {
    local msg=$1
    local code=${2-1} # default exit code 1
    echo >&2 -e "\n[FATAL] ${msg}"
    exit "$code"
}

# ---
# @description Checks for the existence of required command-line tools.
# @depends die
# ---
check_dependencies() {
    local deps=("ln" "pwd" "unlink" "curl" "git" "wget")
    for dep in "${deps[@]}"; do
        if ! command -v "$dep" &>/dev/null; then
            die "Required command '${dep}' is not installed or not in PATH."
        fi
    done
}

# ---
# @description Checks for the existence of required environment variables.
# @depends die
# ---
check_env_vars() {
    local required_vars=(
        "HOME"
    )
    for var_name in "${required_vars[@]}"; do
        if [[ -z "${!var_name-}" ]]; then
            die "Required environment variable '${var_name}' is not set or is empty."
        fi
    done
}

main() {
    check_env_vars
    check_dependencies

    if [ -f "$HOME/.vimrc" ]; then
       unlink "$HOME/.vimrc"
    fi
    ln -s "$(pwd)/.vimrc" "$HOME/.vimrc"
    if [ -f "$HOME/.zshrc" ]; then
       unlink "$HOME/.zshrc"
    fi
    ln -s "$(pwd)/.zshrc" "$HOME/.zshrc"

    sudo apt-get update
    sudo apt-get install -y zsh jq

    sudo wget https://github.com/mikefarah/yq/releases/latest/download/yq_linux_amd64 -O /usr/local/bin/yq && sudo chmod +x /usr/local/bin/yq

    chsh -s $(which zsh)

    curl -o- "https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh" | bash
}

# ---
# Run the main function, passing all command-line arguments to it.
# ---
main "$@"
