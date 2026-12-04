# Buildgnoot - ncurses package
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

define bg-pkg-ncurses
$(call bg-pkg-getprop-raw,$(1),VERSION) = 6.4
$(call bg-pkg-getprop-raw,$(1),URI) = $(CONFIG_BG_GNU_MIRROR)/gnu/ncurses/ncurses-$$($(call bg-pkg-getprop-raw,$(1),VERSION)).tar.gz
$(call bg-pkg-getprop-raw,$(1),SHA256) = 6931283d9ac87c5073f30b6290c4c75f21632bb4fc3603ac8100812bed248159
$$(eval $$(call bg-fetch-tarball,$(1)))

$(call bg-pkg-getprop-raw,$(1),AUTOTOOLS_CONFIGURE_FLAGS) = \
	LDFLAGS="-lpthread" \
	CPPFLAGS="-P" \
	CFLAGS="-std=gnu17" \
	--prefix=$$(bg-pkg-install-path)
$(call bg-pkg-getprop-raw,$(1),AUTOTOOLS_BUILD_TARGETS) = $$(bg-empty)

ifeq ($(1),ncurses)
$(call bg-pkg-getprop-raw,$(1),OVERLAY) = $(abspath pkg/ncurses/overlay/)
$(call bg-pkg-getprop-raw,$(1),ENV) = $(bg-pkg-at-cross-env)
$(call bg-pkg-getprop-raw,$(1),AUTOTOOLS_CONFIGURE_FLAGS) += \
	--host=$(CONFIG_BG_TOOLCHAIN_TARGET) \
	--includedir=$$(bg-pkg-install-path)/usr/include \
	--datarootdir=$$(bg-pkg-install-path)/usr/share \
	--with-default-terminfo-dir=/usr/share/terminfo \
	--with-shared \
	--with-debug \
	--without-ada \
	--with-termlib=tinfo \
	--enable-overwrite \
	--without-cxx-binding \
	--disable-stripping \
	--disable-relink \
	--with-versioned-syms \
	--enable-widec
$(call bg-pkg-getprop-raw,$(1),AUTOTOOLS_INSTALL_TARGETS) = \
	TIC_PATH=$(shell command -v tic) \
	install
endif

ifeq ($(1),host-ncurses)
$(call bg-pkg-getprop-raw,$(1),AUTOTOOLS_INSTALL_TARGETS) = install.progs
endif

$$(eval $$(call bg-build-autotools,$(1)))
endef

$(eval $(call bg-pkg-ncurses,ncurses))
$(eval $(call bg-pkg-ncurses,host-ncurses))
