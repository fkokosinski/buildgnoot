# Buildgnoot - procps package
# Copyright (C) 2026 Filip Kokosiński
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <https://www.gnu.org/licenses/>.

PROCPS_VERSION = 4.0.5
PROCPS_URI = https://gitlab.com/procps-ng/procps/-/archive/v$(PROCPS_VERSION)/procps-v$(PROCPS_VERSION).tar.gz
PROCPS_SHA256 = 2c6d7ed9f2acde1d4dd4602c6172fe56eff86953fe8639bd633dbd22cc18f5db
PROCPS_PATCHES = $(abspath pkg/procps/hurd-compatible.patch)
PROCPS_BDEPS = ncurses
PROCPS_ENV = $(bg-pkg-at-cross-env)

PROCPS_SOURCE_POST_HOOK = ./autogen.sh

PROCPS_AUTOTOOLS_RUN_AUTORECONF = yes
PROCPS_AUTOTOOLS_CONFIGURE_FLAGS = \
	CFLAGS="-Wno-discarded-qualifiers -I$(bg-pkg-build-path)/usr/include" \
	--host=$(CONFIG_BG_TOOLCHAIN_TARGET) \
	--prefix=$(bg-pkg-install-path) \
	--includedir=$(bg-pkg-install-path)/usr/include \
	--datarootdir=$(bg-pkg-install-path)/usr/share \
	--disable-watch8bit \
	--disable-nls \
	--disable-modern-top \
    --disable-kill \
    --disable-pidwait

PROCPS_AUTOTOOLS_BUILD_TARGETS = $(bg-empty)
PROCPS_AUTOTOOLS_INSTALL_TARGETS = install

$(eval $(call bg-fetch-tarball,procps))
$(eval $(call bg-build-autotools,procps))
