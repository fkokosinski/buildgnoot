# Buildgnoot - rootfs meta package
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

BG_ROOTFS_VERSION = $(BG_VERSION_MAJOR).$(BG_VERSION_MINOR).$(BG_VERSION_PATCH)
BG_ROOTFS_BDEPS = $(foreach p,$(wildcard ./pkg/*),$(call bg-kconfig-pkg,$(notdir $(p))))
BG_ROOTFS_OVERLAY = $(abspath pkg/bg-rootfs/overlay)

bg-rootfs-download:
	@:

bg-rootfs-source:
	@:

bg-rootfs-build:
	@:

bg-rootfs-install: $(call bg-pkg-install-path,bg-rootfs).stamp

$(call bg-pkg-install-path,bg-rootfs).stamp: $(foreach p,$(BG_ROOTFS_BDEPS),$(call bg-pkg-deferred-install-path,$(p)).stamp) | $(BG_INSTALL_PATH)
	rm -rf $(call bg-pkg-install-path,bg-rootfs)
	mkdir -p $(call bg-pkg-install-path,bg-rootfs)/

	pushd $(call bg-pkg-install-path,bg-rootfs)/
	$(foreach p,$(BG_ROOTFS_BDEPS),rsync -av $(call bg-pkg-install-path,$(p))/ .;)
	$(foreach p,$(BG_ROOTFS_BDEPS),$(if $(call bg-pkg-overlay,$(p)),rsync -av $(call bg-pkg-overlay,$(p))/ .;,))
	rsync -av $(call bg-pkg-overlay,bg-rootfs)/ .
	popd

	# TODO: move this to ncurses post-install hook
	tic -x -o $(call bg-pkg-install-path,bg-rootfs)/usr/share/terminfo $(call bg-pkg-source-path,ncurses)/misc/terminfo.src

	# FHS 3.0
	mkdir -p $(call bg-pkg-install-path,bg-rootfs)/bin
	mkdir -p $(call bg-pkg-install-path,bg-rootfs)/boot
	mkdir -p $(call bg-pkg-install-path,bg-rootfs)/dev
	mkdir -p $(call bg-pkg-install-path,bg-rootfs)/etc
	mkdir -p $(call bg-pkg-install-path,bg-rootfs)/home
	mkdir -p $(call bg-pkg-install-path,bg-rootfs)/lib
	mkdir -p $(call bg-pkg-install-path,bg-rootfs)/media
	mkdir -p $(call bg-pkg-install-path,bg-rootfs)/mnt
	mkdir -p $(call bg-pkg-install-path,bg-rootfs)/opt
	mkdir -p $(call bg-pkg-install-path,bg-rootfs)/root
	mkdir -p $(call bg-pkg-install-path,bg-rootfs)/sbin
	mkdir -p $(call bg-pkg-install-path,bg-rootfs)/tmp
	mkdir -p $(call bg-pkg-install-path,bg-rootfs)/usr
	mkdir -p $(call bg-pkg-install-path,bg-rootfs)/usr/bin
	mkdir -p $(call bg-pkg-install-path,bg-rootfs)/usr/lib
	mkdir -p $(call bg-pkg-install-path,bg-rootfs)/usr/local
	mkdir -p $(call bg-pkg-install-path,bg-rootfs)/usr/sbin
	mkdir -p $(call bg-pkg-install-path,bg-rootfs)/usr/share

	touch $@

bg-rootfs: bg-rootfs-install

.PHONY: \
	bg-rootfs \
	bg-rootfs-install \
	bg-rootfs-build \
	bg-rootfs-source \
	bg-rootfs-download
