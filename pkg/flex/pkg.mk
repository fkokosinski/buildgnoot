# Buildgnoot - flex package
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

FLEX_VERSION = 2.7.18
FLEX_URI = https://github.com/westes/flex/releases/download/v$(FLEX_VERSION)/flex-$(FLEX_VERSION).tar.gz
FLEX_SHA256 = c4c3c44ba8b8688b5004224a4667ba86a5a896b513ed67559bc63f474e58f261
FLEX_ENV = $(bg-pkg-at-cross-env)

FLEX_AUTOTOOLS_CONFIGURE_FLAGS = \
	--prefix=$(bg-pkg-install-path) \
	--includedir=$(bg-pkg-install-path)/usr/include \
	--datarootdir=$(bg-pkg-install-path)/usr/share \
	--libexecdir=$(bg-pkg-install-path)/usr/libexec \
	--host=$(CONFIG_BG_TOOLCHAIN_TARGET)
FLEX_AUTOTOOLS_BUILD_TARGETS = $(bg-space)
FLEX_AUTOTOOLS_INSTALL_TARGETS = install

$(eval $(call bg-fetch-tarball,flex))
$(eval $(call bg-build-autotools,flex))
