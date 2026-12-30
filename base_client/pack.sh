#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

if [[ ! -f "$SCRIPT_DIR/pack.toml" ]]; then
    echo "Error: $SCRIPT_DIR/pack.toml not found." >&2
    exit 1
fi

find_packwiz() {
    if command -v packwiz >/dev/null 2>&1; then
        command -v packwiz
        return 0
    fi
    if command -v go >/dev/null 2>&1; then
        local gopath_bin
        gopath_bin="$(go env GOPATH)/bin/packwiz"
        if [[ -x "$gopath_bin" ]]; then
            echo "$gopath_bin"
            return 0
        fi
    fi
    for candidate in \
        "$HOME/go/bin/packwiz" \
        "$HOME/.local/bin/packwiz" \
        "/usr/local/bin/packwiz"
    do
        if [[ -x "$candidate" ]]; then
            echo "$candidate"
            return 0
        fi
    done
    return 1
}

ensure_packwiz() {
    PACKWIZ_BIN="$(find_packwiz || true)"
    if [[ -n "$PACKWIZ_BIN" ]]; then
        return 0
    fi
    if command -v go >/dev/null 2>&1 && [[ -t 0 ]]; then
        echo "packwiz is not installed, but Go was found."
        read -r -p "Install packwiz now with 'go install github.com/packwiz/packwiz@latest'? [y/N] " reply
        if [[ "$reply" =~ ^[Yy]$ ]]; then
            go install github.com/packwiz/packwiz@latest
            PACKWIZ_BIN="$(find_packwiz || true)"
        fi
    fi
    if [[ -z "$PACKWIZ_BIN" ]]; then
        echo "Error: packwiz is required to build this modpack." >&2
        echo "Option 1 (Go 1.24+): go install github.com/packwiz/packwiz@latest" >&2
        echo "Option 2 (prebuilt): https://github.com/packwiz/packwiz" >&2
        exit 1
    fi
}

check_sterility() {
    local forbidden=()
    shopt -s nullglob dotglob
    local p
    for p in \
        "$SCRIPT_DIR/config/sodium-fingerprint.json" \
        "$SCRIPT_DIR/config/sodium-fingerprint.json."* \
        "$SCRIPT_DIR/config/iris.properties" \
        "$SCRIPT_DIR/config/iris.properties."* \
        "$SCRIPT_DIR/config/NoChatReports" \
        "$SCRIPT_DIR/config/nochatreports"* \
        "$SCRIPT_DIR/config/authme.jsonc" \
        "$SCRIPT_DIR/config/authme.jsonc."* \
        "$SCRIPT_DIR/config/packed_packs/__version.json" \
        "$SCRIPT_DIR/config/DistantHorizons.toml."* \
        "$SCRIPT_DIR/config/yosbr/config."* \
        "$SCRIPT_DIR/config/yosbr/config/DistantHorizons.toml."*
    do
        if [[ -e "$p" ]]; then
            forbidden+=("${p#"$SCRIPT_DIR"/}")
        fi
    done

    local entry
    for entry in "$SCRIPT_DIR/config/crash_assistant/"*; do
        if [[ "$(basename -- "$entry")" != "config.toml" ]]; then
            forbidden+=("${entry#"$SCRIPT_DIR"/}")
        fi
    done
    shopt -u nullglob dotglob

    if (( ${#forbidden[@]} > 0 )); then
        echo "Error: Aborting export — unexpected local/private file(s) found:" >&2
        local item
        for item in "${forbidden[@]}"; do
            echo "  - $item" >&2
        done
        exit 1
    fi
}

ensure_packwiz
check_sterility

cd "$SCRIPT_DIR"
"$PACKWIZ_BIN" refresh
"$PACKWIZ_BIN" mr export
echo "Done. Import the generated .mrpack file from $SCRIPT_DIR into your launcher."