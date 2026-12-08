# Buildgnoot - grep package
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

GREP_VERSION = 3.12
GREP_URI = $(CONFIG_BG_GNU_MIRROR)/gnu/grep/grep-$(GREP_VERSION).tar.xz
GREP_SHA256 = 2649b27c0e90e632eadcd757be06c6e9a4f48d941de51e7c0f83ff76408a07b9
GREP_ENV = $(bg-pkg-at-cross-env)

GREP_AUTOTOOLS_CONFIGURE_FLAGS = \
	--prefix=$(bg-pkg-install-path) \
	--includedir=$(bg-pkg-install-path)/usr/include \
	--datarootdir=$(bg-pkg-install-path)/usr/share \
	--host=$(CONFIG_BG_TOOLCHAIN_TARGET)
GREP_AUTOTOOLS_BUILD_TARGETS = $(bg-space)
GREP_AUTOTOOLS_INSTALL_TARGETS = install

$(eval $(call bg-fetch-tarball,grep))
$(eval $(call bg-build-autotools,grep))
