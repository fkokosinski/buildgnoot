# Buildgnoot - QEMU machinery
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

run: $(bg-pkg-install-path,bg-image)
	qemu-system-x86_64 \
		-M $(CONFIG_BG_EMU_QEMU_MACHINE) \
		-hda .install/bg-image-0.2.0.img \
		-m $(CONFIG_BG_EMU_MEM_SIZE)G \
		-nographic \
		-serial mon:stdio \
		-smp $(CONFIG_BG_EMU_NUM_CORES)

.PHONY: run
