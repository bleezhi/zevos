#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PROFILE_DIR="${ROOT_DIR}/config/archiso/zevos"
OUT_DIR="${ROOT_DIR}/out"
WORK_DIR="${ROOT_DIR}/work"

if [[ "${EUID}" -ne 0 ]]; then
  echo "Run this script as root (for example: sudo ./scripts/build-iso.sh)." >&2
  exit 1
fi

if ! command -v mkarchiso >/dev/null 2>&1; then
  echo "mkarchiso was not found. Install archiso with: pacman -S archiso" >&2
  exit 1
fi

if [[ ! -f "${PROFILE_DIR}/profiledef.sh" || ! -f "${PROFILE_DIR}/packages.x86_64" ]]; then
  echo "The ZevOS archiso profile is incomplete: ${PROFILE_DIR}" >&2
  exit 1
fi

mkdir -p "${OUT_DIR}" "${WORK_DIR}"
mkarchiso -v -w "${WORK_DIR}" -o "${OUT_DIR}" "${PROFILE_DIR}"

echo
echo "ZevOS ISO build completed. Artifacts:"
find "${OUT_DIR}" -maxdepth 1 -type f -name '*.iso' -printf '%f\n'
