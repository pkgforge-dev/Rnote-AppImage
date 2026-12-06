#!/bin/sh

set -eu

ARCH=$(uname -m)

echo "Installing debloated packages..."
echo "---------------------------------------------------------------"
get-debloated-pkgs --add-common --prefer-nano

echo "Building package and its dependencies..."
echo "---------------------------------------------------------------"
# rnote's meson build requires appstream, which the Arch PKGBUILD does not list
export PRE_BUILD_CMDS="sed -i \"s|^makedepends=(|makedepends=('appstream' |\" PKGBUILD"
make-aur-package --archlinux-pkg rnote
