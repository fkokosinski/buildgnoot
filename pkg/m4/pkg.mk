# Buildgnoot - m4 package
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

M4_VERSION = 1.4.21
M4_URI = $(CONFIG_BG_GNU_MIRROR)/gnu/m4/m4-$(M4_VERSION).tar.xz
M4_SHA256 = f25c6ab51548a73a75558742fb031e0625d6485fe5f9155949d6486a2408ab66
M4_ENV = $(bg-pkg-at-cross-env)

M4_SOURCE_POST_HOOK = touch doc/m4.1

M4_AUTOTOOLS_CONFIGURE_FLAGS = \
	--prefix=$(bg-pkg-install-path) \
	--includedir=$(bg-pkg-install-path)/usr/include \
	--datarootdir=$(bg-pkg-install-path)/usr/share \
	--libexecdir=$(bg-pkg-install-path)/usr/libexec \
	--host=$(CONFIG_BG_TOOLCHAIN_TARGET) \
	--disable-nls \
	ac_cv_func_posix_spawn_file_actions_addchdir=yes \
	ac_cv_func_posix_spawn_file_actions_addfchdir=yes \
	gl_cv_header_working_fcntl_h=bad-O_DIRECTORY
M4_AUTOTOOLS_BUILD_TARGETS = -o $(bg-pkg-source-path)/doc/m4.1
M4_AUTOTOOLS_INSTALL_TARGETS = install

$(eval $(call bg-fetch-tarball,m4))
$(eval $(call bg-build-autotools,m4))
