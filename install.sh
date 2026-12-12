#!/usr/bin/env bash
set -e

THEME_NAME="ambed"
THEME_DIR="/usr/share/plymouth/themes/$THEME_NAME"

if [ ! -d "./$THEME_NAME" ]; then
  echo "Error: '$THEME_NAME' folder not found in the current directory."
  exit 1
fi

echo "Installing $THEME_NAME Plymouth theme..."
sudo mkdir -p "$THEME_DIR"
sudo cp -r "./$THEME_NAME/." "$THEME_DIR/"

echo "Setting $THEME_NAME as the default theme..."
sudo update-alternatives --install /usr/share/plymouth/themes/default.plymouth default.plymouth "$THEME_DIR/$THEME_NAME.plymouth" 100
sudo update-alternatives --set default.plymouth "$THEME_DIR/$THEME_NAME.plymouth"

echo "Updating initramfs..."
sudo update-initramfs -u

echo "Installation complete! Reboot your system to see the new boot screen."
