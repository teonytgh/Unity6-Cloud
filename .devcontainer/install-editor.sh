#!/usr/bin/env bash
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"
editor=$(awk '$1=="m_EditorVersion:" {print $2; exit}' ProjectSettings/ProjectVersion.txt)
if ! command -v unity >/dev/null && [[ ! -x "$HOME/.local/bin/unity" ]]; then
    installer=$(mktemp)
    trap 'rm -- "$installer"' EXIT
    curl -fsSL https://unity.com/install.sh -o "$installer"
    UNITY_CLI_VERSION=1.0.0 bash "$installer"
fi
export PATH="$HOME/.local/bin:$PATH"
unity install "$editor" --module android --cm --yes --accept-eula
