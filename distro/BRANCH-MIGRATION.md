# Branch migration policy

This policy defines how the original freestanding ZevOS project transitions into ZevOS Linux.

## Before ZevOS Linux 1.0

Do not rename, delete, archive, or repurpose the legacy branches.

| Branch | Role during development |
| --- | --- |
| `main` | Original freestanding ZevOS |
| `nightly` | Original freestanding ZevOS nightly development |
| `linux-distro` | ZevOS Linux distribution development |

The Linux distribution is developed independently on `linux-distro`. The original kernel history, tags, releases, and source remain available.

## 1.0 cutover gate

Branch migration is allowed only after all of the following are true:

- ZevOS Linux 1.0 has been published as a GitHub release.
- The published ISO has been tested in a UEFI virtual machine from boot through installation.
- Installation and first boot have been tested using disposable virtual disks.
- A clean install and a documented upgrade path have been validated.
- Release artifacts, checksums, installation instructions, and known issues are published.
- CI workflows and repository links have been reviewed for the new default branch.

Do not treat a successful package build or an experimental ISO as satisfying this gate.

## Cutover sequence

After the 1.0 gate is satisfied:

1. Preserve the current legacy `main` tip and rename `main` to `main-og`.
2. Preserve the current legacy `nightly` tip and rename `nightly` to `nightly-og`.
3. Rename `linux-distro` to `main`.
4. Set `main` as the repository default branch.
5. Update workflow branch filters, badges, documentation, Pages/build settings, branch protection, and open pull requests as needed.
6. Verify all historical tags and releases remain accessible.
7. Publish a migration notice linking to the legacy branches.

Perform the rename as a coordinated maintenance operation. Do not delete the legacy branches after the rename.

## After cutover

| Branch | Role |
| --- | --- |
| `main` | ZevOS Linux |
| `main-og` | Original freestanding ZevOS |
| `nightly-og` | Original freestanding ZevOS nightly development |

The old kernel remains part of ZevOS history and may continue as a separate archival or experimental line, but it is no longer the default product branch.