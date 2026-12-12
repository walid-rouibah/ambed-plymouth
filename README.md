# Ambed Plymouth Theme

Boot splash theme for Ubuntu / GNOME.

## Preview

![Boot Animation Preview](preview.gif)

## Compatibility

### Supported Systems
The included `install.sh` script works out-of-the-box on **Ubuntu** and Debian-based distributions that use `update-alternatives` and `initramfs-tools`:
- Ubuntu (and official flavors such as Kubuntu, Xubuntu, Ubuntu MATE, etc.)
- Linux Mint
- Pop!_OS
- Zorin OS
- Debian

### Unsupported Systems (for the auto-install script)
The included `install.sh` script **will not work** directly on distributions that use different boot image tools (such as `dracut` or `mkinitcpio`), including:
- Fedora / RHEL / CentOS
- Arch Linux / Manjaro / EndeavourOS
- openSUSE

*(Users on these distributions must install the `ambed` theme folder manually into `/usr/share/plymouth/themes/` and rebuild their boot image using their system's respective command).*

## Installation

```bash
git clone [https://github.com/walid-rouibah/ambed-plymouth.git](https://github.com/walid-rouibah/ambed-plymouth.git)
cd ambed-plymouth
chmod +x install.sh
./install.sh
```

Reboot your computer after installation finishes to see the new boot screen.

## Uninstall / Restore Default Theme

To revert to your system's previous boot screen:

```bash
sudo update-alternatives --config default.plymouth
sudo update-initramfs -u
```
