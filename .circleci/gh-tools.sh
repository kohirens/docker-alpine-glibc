#!/bin/sh

set -e

download_gh() {
    GH_VER=2.106.0
    echo "Download and install GitHub CLI"
    curl -LO https://github.com/cli/cli/releases/download/v${GH_VER}/gh_${GH_VER}_linux_amd64.tar.gz
    tar -xz -f gh_${GH_VER}_linux_amd64.tar.gz
    chmod +x gh_${GH_VER}_linux_amd64/bin/gh
}

has_release() {
    if gh release view "${GLIBC_VER_FULL}" >/dev/null 2>&1; then
        echo "yes"
    else
        echo "no"
    fi
}