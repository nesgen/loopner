#!/bin/bash
# install.sh – установка loopner и симлинка lpn в систему

set -e

INSTALL_DIR="/usr/local/bin"
SCRIPT_NAME="loopner"
LINK_NAME="lpn"
SOURCE_SCRIPT="$(cd "$(dirname "$0")" && pwd)/$SCRIPT_NAME"

# Проверка прав
if [ "$EUID" -ne 0 ]; then
    echo "Please run with sudo: sudo $0"
    exit 1
fi

# Проверка наличия исходного скрипта
if [ ! -f "$SOURCE_SCRIPT" ]; then
    echo "Error: $SCRIPT_NAME not found in current directory"
    exit 1
fi

# Проверка зависимостей
MISSING=()
for cmd in getopt bc; do
    if ! command -v "$cmd" &>/dev/null; then
        MISSING+=("$cmd")
    fi
done
if [ ${#MISSING[@]} -gt 0 ]; then
    echo "Missing dependencies: ${MISSING[*]}"
    echo "Install them with:"
    echo "  Ubuntu/Debian: sudo apt install ${MISSING[*]}"
    echo "  CentOS/RHEL:   sudo yum install ${MISSING[*]}"
    echo "  Arch:          sudo pacman -S ${MISSING[*]}"
    exit 1
fi

# Копирование и настройка
cp "$SOURCE_SCRIPT" "$INSTALL_DIR/$SCRIPT_NAME"
chmod 755 "$INSTALL_DIR/$SCRIPT_NAME"
ln -sf "$INSTALL_DIR/$SCRIPT_NAME" "$INSTALL_DIR/$LINK_NAME"

echo "✅ Installation successful!"
echo "   $INSTALL_DIR/$SCRIPT_NAME"
echo "   $INSTALL_DIR/$LINK_NAME -> $INSTALL_DIR/$SCRIPT_NAME"
echo ""
echo "Now you can use: loopner --help   or   lpn --help"
