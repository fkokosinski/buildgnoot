# Buildgnoot - gawk package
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

GAWK_VERSION = 5.3.2
GAWK_URI = $(CONFIG_BG_GNU_MIRROR)/gnu/gawk/gawk-$(GAWK_VERSION).tar.xz
GAWK_SHA256 = f8c3486509de705192138b00ef2c00bbbdd0e84c30d5c07d23fc73a9dc4cc9cc
GAWK_ENV = $(bg-pkg-at-cross-env)

GAWK_AUTOTOOLS_CONFIGURE_FLAGS = \
	--prefix=$(bg-pkg-install-path) \
	--includedir=$(bg-pkg-install-path)/usr/include \
	--datarootdir=$(bg-pkg-install-path)/usr/share \
	--libexecdir=$(bg-pkg-install-path)/usr/libexec \
	--host=$(CONFIG_BG_TOOLCHAIN_TARGET) \
	--disable-nls
GAWK_AUTOTOOLS_BUILD_TARGETS = $(bg-space)
GAWK_AUTOTOOLS_INSTALL_TARGETS = install

$(eval $(call bg-fetch-tarball,gawk))
$(eval $(call bg-build-autotools,gawk))
