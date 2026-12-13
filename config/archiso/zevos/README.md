# ZevOS Archiso profile

This is the first live-system profile for ZevOS Linux. It uses upstream Arch Linux packages and archiso to produce an x86_64 UEFI live ISO.

## Included base

- Upstream Linux kernel, CPU microcode and firmware
- systemd userspace
- pacman and Arch package keyring
- NetworkManager, iwd and wpa_supplicant
- Basic networking, hardware inspection and troubleshooting tools
- Filesystem, partitioning, encryption and LVM utilities

The image currently boots to a console. The live ISO automatically logs root into tty1 and enables NetworkManager. A graphical desktop and disk installer are not included yet.

## Build

Use an up-to-date Arch Linux build host or container with `archiso` installed:

```sh
sudo pacman -Syu --needed archiso
sudo bash ./scripts/build-iso.sh
```

The resulting ISO is written to `out/`. Temporary work files are written to `work/`.

## Safety

This is a live environment only. It does not automatically partition, format, mount or install to internal disks. Treat it as experimental and test it in a virtual machine first.
