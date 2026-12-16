# Change Log

## [Unreleased] - yyyy-mm-dd

### Added

- `run` Makefile target
- Kconfig options:
  * `CONFIG_BG_EMU_QEMU_MACHINE`
  * `CONFIG_BG_EMU_MEM_SIZE`
  * `CONFIG_BG_EMU_NUM_CORES`

### Changed

- `ncurses`: pkg-config files are no longer provided by an overlay
- `file`: no longer requires setting `MAGIC` manually

## [0.2.0] - 2026-12-11

### Added

- Per-package Kconfig options
  * Packages have their own `CONFIG_PKG_<pkg>`
  * Kconfig options are separate for target and host-side builds

- Default MOTD for root filesystem

- Makefile targets
  * `allyesconfig` to y-select all boolean Kconfig options
  * `bg-version` to print the current Buildgnoot release version
  * defconfig targets

- Kconfig options
  * `CONFIG_BG_GNU_MIRROR`
  * `CONFIG_BG_BUILD_JOBS_LIMIT`

- New packages
  * `binutils` (target)
  * `ed`
  * `file`
  * `flex`
  * `gawk`
  * `grep`
  * `host-ncurses`
  * `m4`
  * `nano`
  * `pkg-config-lite` (target)
  * `procps`

- `bg-pkg-at-cross-env` autotools helper

- `fetch-tarball` now supports lzip

### Changed

- Renamed packages
  * `binutils` to `host-binutils`
  * `gcc-stage-1` to `host-gcc-stage-1`
  * `gcc` to `host-gcc`
  * `pkg-config-lite` to `host-pkg-config-lite`
  * `mig` to `host-mig`

- `gnumach` configuration now supports SMP

- `ncurses` now provides an overlay with pkg-config metadata file

- `build-autotools` now rsyncs build dependencies

- packages are now installed in FHS-compliant directories

- installed files in `bg-rootfs` are now chown'd to `0:0`

- `bg-pkg-fmtprop` is now implemented as a loadable GNU MAke extension

## [0.1.0] - 2026-11-21

Initial unstable release.
