#!/bin/sh

set -e

download_gh() {
    echo "Downloading GitHub CLI And Publish Release"
    curl -LO https://github.com/cli/cli/releases/download/v2.48.0/gh_2.106.0_linux_amd64.tar.gz
    tar -xz -f gh_2.106.0_linux_amd64.tar.gz
    chmod +x gh_2.106.0_linux_amd64/bin/gh
}

has_release() {
    set +e
    { r_error=$(gh_2.106.0_linux_amd64/bin/gh release view "${GLIBC_VER_FULL}" 2>&1 >&3 3>&-); } 3>&1
    set -e

    if [ "${r_error}" = "release not found" ]; then
        echo "no"
    else
        echo "yes"
    fi
}