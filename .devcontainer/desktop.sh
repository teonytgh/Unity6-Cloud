#!/usr/bin/env bash
set -euo pipefail

if [[ ${1:-} != --session ]]; then
    if [[ ! -s "$HOME/.vnc/passwd" ]]; then
        install -d -m 700 "$HOME/.vnc"
        x11vnc -storepasswd
    fi
    chmod 600 "$HOME/.vnc/passwd"
    desktop_script=$(realpath "$0")
    cd "$(git rev-parse --show-toplevel)"
    exec dbus-run-session -- xvfb-run -a -s '-screen 0 1280x800x24 -nolisten tcp' "$desktop_script" --session
fi

export XDG_RUNTIME_DIR
XDG_RUNTIME_DIR=$(mktemp -d)
export LIBGL_ALWAYS_SOFTWARE=1
openbox &
window_manager=$!
x11vnc -localhost -rfbport 5900 -rfbauth "$HOME/.vnc/passwd" -forever -shared &
vnc=$!
websockify --web=/usr/share/novnc 0.0.0.0:6080 127.0.0.1:5900 &
web=$!
hub=""
cleanup() {
    if [[ -n $hub ]]; then
        kill "$hub" 2>/dev/null || true
    fi
    kill "$web" "$vnc" "$window_manager" 2>/dev/null || true
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

if [[ -n ${CODESPACE_NAME:-} && -n ${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN:-} ]]; then
    printf 'Private desktop: https://%s-6080.%s/vnc.html?autoconnect=1&resize=scale\n' \
        "$CODESPACE_NAME" "$GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN"
fi
unset BROWSER
xdg-settings set default-web-browser firefox.desktop
xdg-mime default unityhub.desktop x-scheme-handler/unityhub
if [[ ${UNITY_DESKTOP_CHECK_ONLY:-0} != 1 ]]; then
    gnome-keyring-daemon --start --components=secrets >/dev/null
    unityhub &
    hub=$!
fi
wait -n "$vnc" "$web"
