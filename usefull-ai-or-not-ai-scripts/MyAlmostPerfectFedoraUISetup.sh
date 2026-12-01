#!/usr/bin/env bash
set -e
##################### i had cosmic installed, great but buggy ui environment ##################
echo "=== 1. Ensuring Wayland & GDM are active ==="
sudo sed -i 's/^WaylandEnable=false/#WaylandEnable=false/' /etc/gdm/custom.conf
sudo systemctl disable cosmic-greeter 2>/dev/null || true

sudo systemctl enable gdm --force

echo "=== 2. Cleaning up any leftover COSMIC locks/packages ==="
sudo rm -f /etc/dnf/protected.d/cosmic*.conf
sudo dnf group remove -y cosmic-desktop-environment 2>/dev/null || true
sudo dnf remove -y cosmic-desktop cosmic-greeter 2>/dev/null || true
# i would not use it, but just in case # sudo dnf autoremove -y
############
echo "=== 3. Installing GNOME Tweaks, Fonts, Icons & Extension Manager ==="
sudo dnf install -y gnome-tweaks rsms-inter-fonts papirus-icon-theme
flatpak remote-add --if-not-exists flathub https://flathub.org
flatpak install -y flathub com.mattjakeman.ExtensionManager

echo "=== 4. Applying Warmer UI, Fonts & Compact Scaling ==="
# Enable user extensions
gsettings set org.gnome.shell disable-user-extensions false

# Set warmer, cleaner typography & softer Papirus icons
gsettings set org.gnome.desktop.interface font-name 'Inter 11'
gsettings set org.gnome.desktop.interface document-font-name 'Inter 11'
gsettings set org.gnome.desktop.interface icon-theme 'Papirus'

# Subtle Night Light for less harsh blue light
gsettings set org.gnome.settings-daemon.plugins.color night-light-enabled true
gsettings set org.gnome.settings-daemon.plugins.color night-light-temperature 4200

# Compact Dash / Panel icon sizes & thin indicator bars (applies if extensions are installed)
gsettings set org.gnome.shell.extensions.dash-to-dock dash-max-icon-size 32 2>/dev/null || true
gsettings set org.gnome.shell.extensions.dash-to-dock custom-theme-shrink true 2>/dev/null || true
gsettings set org.gnome.shell.extensions.dash-to-panel panel-sizes '{"0":36}' 2>/dev/null || true
gsettings set org.gnome.shell.extensions.dash-to-panel dot-size 2 2>/dev/null || true

echo "=== Setup Complete! ==="
echo "Tip: Open Extension Manager to fine-tune Blur My Shell, Rounded Window Corners, and Just Perfection (Dash Icon Size -> 32px)."
