# Buildgnoot - libacpica package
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

LIBACPICA_VERSION = fd286403844463d9652841af47db1afe4b76e8c4
LIBACPICA_URI = https://salsa.debian.org/hurd-team/libacpica.git
LIBACPICA_ENV = $(bg-pkg-at-cross-env)
LIBACPICA_PATCHES = $(foreach p,$(wildcard pkg/libacpica/patches/*.diff),$(abspath $(p)))
LIBACPICA_BDEPS = libirqhelp libpciaccess

LIBACPICA_MAKE_BUILD_TARGETS = \
	PREFIX=$(bg-pkg-install-path) \
	CFLAGS="-g -O2 -Wall -D__KERNEL__ -std=gnu99 -fgnu89-inline -fno-strict-aliasing -fPIC -D_GNU_SOURCE -D_FILE_OFFSET_BITS=64 -I./drivers/acpi/acpica -I./include -I./include/acpi/platform -I ./usr/include" \
	all

LIBACPICA_MAKE_INSTALL_TARGETS = \
	PREFIX=$(bg-pkg-install-path) \
	install
	
$(eval $(call bg-fetch-git,libacpica))
$(eval $(call bg-build-make,libacpica))
