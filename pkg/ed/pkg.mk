# Buildgnoot - ed package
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

ED_VERSION = 1.22.6
ED_URI = $(CONFIG_BG_GNU_MIRROR)/gnu/ed/ed-$(ED_VERSION).tar.lz
ED_SHA256 = 3f33b22135219c39c3c695f7b7171c2567d3e2a17c798c0a90607320cbb268f2

ED_AUTOTOOLS_CONFIGURE_FLAGS = \
	$(bg-pkg-at-cross-env) \
	--prefix=$(bg-pkg-install-path) \
	--includedir=$(bg-pkg-install-path)/usr/include \
	--datarootdir=$(bg-pkg-install-path)/usr/share \
	--libexecdir=$(bg-pkg-install-path)/usr/libexec \
	--host=$(CONFIG_BG_TOOLCHAIN_TARGET)

ED_AUTOTOOLS_BUILD_TARGETS = $(bg-empty)
ED_AUTOTOOLS_INSTALL_TARGETS = install

$(eval $(call bg-fetch-tarball,ed))
$(eval $(call bg-build-autotools,ed))
