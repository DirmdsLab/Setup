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
        echo ""
        echo "========== NixOS Setup =========="
        echo "1. Setup OS"
        echo "2. Exit"
        echo "================================="
        echo ""

        read -rp "Select an option: " choice

        case "$choice" in
            1)
                echo ""
                read -rp "Are you sure you want to setup NixOS? (y/n): " confirm

                case "$confirm" in
                    y|Y)
                        CONFIG_DIR="$HOME/Configuration-NixOS"

                        echo ""
                        echo "[+] Creating configuration directory..."

                        if ! mkdir -p "$CONFIG_DIR"; then
                            echo "[-] Failed to create configuration directory"
                            break
                        fi

                        echo "[+] Cloning NixOs repository..."

                        if ! git clone https://github.com/DirmdsLab/NixOs.git "$CONFIG_DIR/NixOs"; then
                            echo "[-] Failed to clone NixOs repository"
                            break
                        fi

                        echo "[+] Cloning Hyprland repository..."

                        if ! git clone https://github.com/DirmdsLab/Hyprland.git "$CONFIG_DIR/Hyprland"; then
                            echo "[-] Failed to clone Hyprland repository"
                            break
                        fi

                        echo ""
                        echo "[+] Both repositories cloned successfully!"

                        echo ""
                        echo "========================================"
                        echo "[+] Clone completed successfully!"
                        echo ""
                        echo "Run setup.sh in NixOS to continue:"
                        echo ""
                        echo "cd ~/Configuration-NixOS/NixOs"
                        echo "./setup.sh"
                        echo ""
                        echo "Run setup.sh in Hyprland to continue:"
                        echo ""
                        echo "cd ~/Configuration-NixOS/Hyprland"
                        echo "./setup.sh"
                        echo "========================================"
                        ;;

                    n|N)
                        echo "[-] Setup cancelled"
                        ;;

                    *)
                        echo "[-] Invalid confirmation. Exiting..."
                        ;;
                esac
                ;;

            2)
                echo "Exiting..."
                ;;

            *)
                echo "[-] Invalid option"
                ;;
        esac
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