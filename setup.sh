#!/bin/bash

set -euo pipefail

log() {
    echo "log: $1"
}

ok() {
    echo "ok: $1"
}

error() {
    echo "error: $1" >&2
}

require_command() {
    local command_name="$1"

    if command -v "$command_name" >/dev/null 2>&1; then
        ok "$command_name is installed: $($command_name --version | head -n 1)"
    else
        error "$command_name is not installed"
        exit 1
    fi
}

log "checking required package managers"
require_command brew
require_command mise

log "configuring global mise tools"
mise use --global --yes node@lts pnpm@latest rust@stable uv@latest bitwarden-secrets-manager@latest 'pypi:litellm[extras=proxy,python=3.12]@latest'
ok "global mise tools configured"

log "running mise bootstrap"
mise bootstrap
ok "mise bootstrap completed"

log "installing bundled brew packages"
brew bundle --verbose
ok "bundled brew packages installed"
