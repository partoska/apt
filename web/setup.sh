#!/bin/sh
#
# Adds the Partoska Laboratory APT repository, <https://partoska.github.io/apt>,
# or removes it again:
#
#   curl -fsSL https://partoska.github.io/apt/setup.sh | sudo sh
#   curl -fsSL https://partoska.github.io/apt/setup.sh | sudo sh -s -- --remove
#
# Writes or deletes the signing key and the source list, then updates the
# package index. Neither installs nor removes packages. Running it again is
# harmless.

set -eu

URL="https://partoska.github.io/apt"
KEYRING="/usr/share/keyrings/partoska.gpg"
LIST="/etc/apt/sources.list.d/partoska.list"

fail() {
    echo "setup.sh: $*" >&2
    exit 1
}

add() {
    command -v curl >/dev/null || fail "curl not found, install it first"

    arch=$(dpkg --print-architecture)
    case $arch in
        amd64 | arm64 | armhf) ;;
        *) fail "no packages for $arch, only for amd64, arm64 and armhf" ;;
    esac

    # Downloaded aside first, so that a failure leaves the old key in place.
    tmp=$(mktemp)
    trap 'rm -f "$tmp"' EXIT
    curl -fsSL "$URL/partoska.gpg" -o "$tmp" ||
        fail "cannot download the signing key"
    [ -s "$tmp" ] || fail "the downloaded signing key is empty"

    # Mode 644 whatever the umask: apt reads both as an unprivileged user.
    mkdir -p "${KEYRING%/*}" "${LIST%/*}"
    install -m 644 "$tmp" "$KEYRING"
    echo "deb [signed-by=$KEYRING] $URL ./" >"$tmp"
    install -m 644 "$tmp" "$LIST"

    apt-get update

    echo
    echo "The Partoska repository is ready. Install a tool with, for example:"
    echo "  sudo apt install p6a"
}

remove() {
    if [ ! -e "$LIST" ] && [ ! -e "$KEYRING" ]; then
        echo "The Partoska repository is not set up, nothing to remove."
        return
    fi

    # The list goes first: without its key, apt would report an error.
    rm -f "$LIST"
    rm -f "$KEYRING"

    apt-get update

    echo
    echo "The Partoska repository is removed. Installed tools stay until you"
    echo "remove them with, for example:"
    echo "  sudo apt remove p6a"
}

main() {
    action=add
    case ${1-} in
        "") ;;
        --remove) action=remove ;;
        *) fail "unknown option $1, there is only --remove" ;;
    esac

    for tool in apt-get dpkg; do
        command -v "$tool" >/dev/null ||
            fail "$tool not found, this needs Debian, Ubuntu or a relative"
    done
    [ "$(id -u)" -eq 0 ] || fail "needs root, run it with sudo"

    "$action"
}

# Called last, so that a script cut off in the download does nothing.
{ main "$@"; }
