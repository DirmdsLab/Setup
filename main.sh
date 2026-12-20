#!/usr/bin/env bash

# Load OS detection script
source "$(dirname "$0")/Script/os-detec.sh"

# Display system information
echo "Operating System : $OS_NAME"
echo "OS ID            : $OS_ID"
echo "OS Version       : $OS_VERSION"
echo ""

# OS-specific execution
case "$OS_ID" in
    nixos)
        echo "[+] NixOS detected"
        ;;

    termux)
        echo "[+] Termux detected"
        ;;

    macos)
        echo "[+] macOS detected"
        ;;

    linux)
        echo "[+] General Linux detected"
        ;;

    *)
        echo "[-] Unknown operating system"
        ;;
esac