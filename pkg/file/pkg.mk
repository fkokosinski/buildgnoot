# Buildgnoot - file package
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

FILE_VERSION = 5.48
FILE_URI = https://www.astron.com/pub/file/file-$(FILE_VERSION).tar.gz
FILE_SHA256 = ed14656883b23a364b4057c05595d93252da9bc473d30106519519d0da141283
FILE_ENV = $(bg-pkg-at-cross-env)

FILE_AUTOTOOLS_CONFIGURE_FLAGS = \
	--prefix=$(bg-pkg-install-path) \
	--includedir=$(bg-pkg-install-path)/usr/include \
	--datarootdir=$(bg-pkg-install-path)/usr/share \
	--libexecdir=$(bg-pkg-install-path)/usr/libexec \
	--host=$(CONFIG_BG_TOOLCHAIN_TARGET)
FILE_AUTOTOOLS_BUILD_TARGETS = $(bg-space)
FILE_AUTOTOOLS_INSTALL_TARGETS = install

$(eval $(call bg-fetch-tarball,file))
$(eval $(call bg-build-autotools,file))
