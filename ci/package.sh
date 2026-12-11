#!/bin/bash
set -euo pipefail

PKG=syspulse
ROOT=/tmp/build/${PKG}_${VER}

mkdir -p "${ROOT}/DEBIAN" "${ROOT}/usr/bin"
cp /work/dist/syspulse "${ROOT}/usr/bin/${PKG}"
chmod 755 "${ROOT}/usr/bin/${PKG}"

printf '%s\n' \
  "Package: ${PKG}" \
  "Version: ${VER}" \
  "Section: utils" \
  "Priority: optional" \
  "Architecture: amd64" \
  "Maintainer: DevOps Team <devops@example.com>" \
  "Depends: libc6 (>= 2.17)" \
  "Description: Lightweight CLI tool for a system health snapshot" \
  " Reads /proc and reports uptime, load average and memory info." \
  > "${ROOT}/DEBIAN/control"

dpkg-deb --build --root-owner-group "${ROOT}" "/work/dist/${PKG}_${VER}_amd64.deb"

echo "---- dpkg -I ----"
dpkg -I "/work/dist/${PKG}_${VER}_amd64.deb"
echo "---- dpkg -c ----"
dpkg -c "/work/dist/${PKG}_${VER}_amd64.deb"