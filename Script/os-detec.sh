#!/usr/bin/env sh
OS_ID="unknown"
OS_NAME="Unknown"
OS_VERSION="Unknown"

# Detect Termux
if [ -n "$TERMUX_VERSION" ] || [ -d /data/data/com.termux ]; then
    OS_ID="termux"
    OS_NAME="Termux"
    OS_VERSION="${TERMUX_VERSION:-Unknown}"

# Detect macOS
elif [ "$(uname -s 2>/dev/null)" = "Darwin" ]; then
    OS_ID="macos"
    OS_NAME="macOS"
    OS_VERSION="$(sw_vers -productVersion 2>/dev/null || echo Unknown)"

# Detect Linux distributions
elif [ -r /etc/os-release ]; then
    . /etc/os-release
    OS_ID="${ID:-linux}"
    OS_NAME="${PRETTY_NAME:-Linux}"
    OS_VERSION="${VERSION_ID:-Unknown}"

# Detect Linux fallback
elif [ "$(uname -s 2>/dev/null)" = "Linux" ]; then
    OS_ID="linux"
    OS_NAME="Linux"
fi

export OS_ID OS_NAME OS_VERSION