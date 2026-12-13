# ZevOS Linux roadmap

## Phase 0 — project foundation

- [x] Establish the `linux-distro` development branch.
- [x] Document the Arch-compatible binary-distribution direction.
- [x] Add the first `zevos-release` package recipe.
- [x] Add an initial package-build workflow.
- [ ] Verify the package workflow on GitHub Actions.
- [ ] Add pinned build inputs and a recorded package manifest.

## Phase 1 — bootable base

- [ ] Build a minimal x86_64 root filesystem using upstream Arch-compatible packages.
- [ ] Include upstream Linux, firmware, systemd, pacman, systemd-boot, networking, and basic recovery tools.
- [ ] Produce a UEFI bootable live ISO.
- [ ] Boot-test the ISO in QEMU/OVMF.
- [ ] Publish checksums and a build manifest for every test image.

## Phase 2 — installation

- [ ] Add a guided installer with explicit target-disk selection.
- [ ] Show the exact target device and require a second confirmation before destructive operations.
- [ ] Support a straightforward UEFI + ext4 installation.
- [ ] Test installation and first boot using disposable virtual disks.

## Phase 3 — distribution infrastructure

- [ ] Create a ZevOS package repository for packages maintained by the project.
- [ ] Add package signing and repository metadata generation.
- [ ] Automate ISO builds and publish checksums, manifests, and release notes.
- [ ] Document update, rollback, recovery, and supported upgrade behavior.

## Phase 4 — ZevOS identity and applications

- [ ] Establish a coherent default desktop experience.
- [ ] Develop ZevOS-specific tools without replacing proven upstream components prematurely.
- [ ] Keep `zinit` experimental until it has service supervision, dependency ordering, logging, shutdown, and recovery.

## Phase 5 — ZevOS Linux 1.0

- [ ] Complete installation, boot, update, and recovery testing.
- [ ] Publish the 1.0 ISO, checksums, package manifest, documentation, and known issues.
- [ ] Complete the branch migration described in `distro/BRANCH-MIGRATION.md`.

## Engineering rules

- Never run installer tests against a development host's real disks.
- Use disposable virtual machines and virtual disks for destructive testing.
- Do not claim reproducible builds until all package snapshots and build inputs are pinned and recorded.
- Prefer upstream packages and signatures; maintain only the ZevOS-specific package set.
- Preserve the original freestanding OS branches and tags.