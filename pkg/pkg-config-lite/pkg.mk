# Buildgnoot - pkg-config-lite package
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

define bg-pkg-pkg-config-lite
$(call bg-pkg-getprop-raw,$(1),VERSION) = 0.28-1
$(call bg-pkg-getprop-raw,$(1),URI) = https://downloads.sourceforge.net/project/pkgconfiglite/$$($(call bg-pkg-getprop-raw,$(1),VERSION))/pkg-config-lite-$$($(call bg-pkg-getprop-raw,$(1),VERSION)).tar.gz
$(call bg-pkg-getprop-raw,$(1),SHA256) = 21b76ec4e115ee30f9b3077a2506e48e8b837332ed4d30c9776502e69c6a29e5
$$(eval $$(call bg-fetch-tarball,$(1)))

$(call bg-pkg-getprop-raw,$(1),AUTOTOOLS_CONFIGURE_FLAGS) = \
	CFLAGS="-std=gnu17" \
	--prefix=$$(bg-pkg-install-path) \
	--includedir=$$(bg-pkg-install-path)/usr/include \
	--datarootdir=$$(bg-pkg-install-path)/usr/share \

ifeq ($(1),host-pkg-config-lite)
$(call bg-pkg-getprop-raw,$(1),AUTOTOOLS_CONFIGURE_FLAGS) += --disable-host-tool
endif

ifeq ($(1),pkg-config-lite)
$(call bg-pkg-getprop-raw,$(1),ENV) = $(bg-pkg-at-cross-env)
$(call bg-pkg-getprop-raw,$(1),AUTOTOOLS_CONFIGURE_FLAGS) += --host=$(CONFIG_BG_TOOLCHAIN_TARGET)
endif

$(call bg-pkg-getprop-raw,$(1),AUTOTOOLS_BUILD_TARGETS) = $$(bg-space)
$(call bg-pkg-getprop-raw,$(1),AUTOTOOLS_INSTALL_TARGETS) = install
$$(eval $$(call bg-build-autotools,$(1)))
endef

$(eval $(call bg-pkg-pkg-config-lite,host-pkg-config-lite))
$(eval $(call bg-pkg-pkg-config-lite,pkg-config-lite))
