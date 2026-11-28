#!/bin/bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

### Install packages

# Packages can be installed from any enabled yum repo on the image.
# RPMfusion repos are available by default in ublue main images
# List of rpmfusion packages can be found here:
# https://mirrors.rpmfusion.org/mirrorlist?path=free/fedora/updates/43/x86_64/repoview/index.html&protocol=https&redirect=1

dnf5 -y copr enable duxlabs/dms
dnf5 install -y niri dms quickshell
# Disable COPRs so they don't end up enabled on the final image:
dnf5 -y copr disable duxlabs/dms

dnf5 -y copr enable duxlabs/dux-repo
dnf5 -y install dux-greeter dux-search dux-files
dnf5 -y copr disable duxlabs/dux-repo

# cava (audio visualizer)
dnf5 install -y alsa-lib-devel fftw3-devel pulseaudio-libs-devel libtool iniparser-devel pkgconf

flatpak install --system --assumeyes flathub com.ranfdev.DistroShelf
flatpak install --system --assumeyes flathub io.github.kolunmi.Bazaar

systemctl --global add-wants niri.service dms
systemctl --global enable dsearch