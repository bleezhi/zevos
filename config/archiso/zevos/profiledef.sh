#!/usr/bin/env bash

iso_name="zevos"
iso_label="ZEVOS_0_1"
iso_publisher="ZevOS Project"
iso_application="ZevOS Linux Live/Rescue Environment"
iso_version="0.1.0-dev"
install_dir="zevos"
buildmodes=('iso')
bootmodes=('uefi-x64.systemd-boot.esp' 'uefi-x64.systemd-boot.eltorito')

arch="x86_64"
pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=(-comp xz -Xbcj x86 -b 1M)

file_permissions=(
  ["/etc/shadow"]="0:0:400"
)
