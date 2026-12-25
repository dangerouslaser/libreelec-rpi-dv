# SPDX-License-Identifier: GPL-2.0-or-later
# Hades look for Kodi - adapted from LibreELEC-Hades 3.0 (hadesdevls), look only
PKG_NAME="kodi-theme-Hades"
PKG_VERSION="1.0.0"
PKG_LICENSE="GPL-2.0-only AND CC-BY-SA-4.0"
PKG_SITE="https://github.com/hadesdevls/LibreELEC-Hades"
PKG_URL=""
PKG_DEPENDS_TARGET="toolchain kodi"
PKG_LONGDESC="Hades skin for Kodi (look only, adapted to LibreELEC 13 / Kodi 22)"
PKG_TOOLCHAIN="manual"

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/share/kodi/addons/
  cp -a ${PKG_DIR}/files/skin.hades ${INSTALL}/usr/share/kodi/addons/
}
