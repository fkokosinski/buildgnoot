# Buildgnoot - nano package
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

NANO_VERSION = 9.2
NANO_URI = $(CONFIG_BG_GNU_MIRROR)/gnu/nano/nano-$(NANO_VERSION).tar.xz
NANO_SHA256 = 05ecb99247b782e8a5b3a25ed4101dd034b0236902f7449bc9795b717642f7e9
NANO_ENV = $(bg-pkg-at-cross-env)

NANO_BDEPS = ncurses

NANO_AUTOTOOLS_CONFIGURE_FLAGS = \
	CFLAGS="-I$(bg-pkg-build-path)/usr/include" \
	LIBS="-ltinfo" \
	--prefix=$(bg-pkg-install-path) \
	--host=$(CONFIG_BG_TOOLCHAIN_TARGET) \
	--disable-nls

NANO_AUTOTOOLS_BUILD_TARGETS = $(bg-space)
NANO_AUTOTOOLS_INSTALL_TARGETS = install

$(eval $(call bg-fetch-tarball,nano))
$(eval $(call bg-build-autotools,nano))
