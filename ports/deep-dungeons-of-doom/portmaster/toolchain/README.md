# Focal ARM64 runtime toolchain

These scripts build a separate PortMaster compliance candidate against an isolated Ubuntu 20.04 Focal ARM64 sysroot. They do not install packages on the host or change the current Brick PortMaster Test installation, which remains the human-accepted playtest. The 58-package sysroot and pinned FreeType build completed. FreeType requires GLIBC 2.17. The full runtime build completed from the clean checkpoint. Its stripped SHA256 is `29735ea9dc077bf8e1253da74bde1cb9c71906cde18334d5e4ef6434bfe7f3ab` and it is 27,871,664 bytes. It requires at most GLIBC 2.30 and has no RPATH. On the Brick, the firmware loader ran `--version` with only Focal OpenSSL 1.1 libraries bundled. Core libraries, FreeType, ALSA and udev resolved from firmware. ALSA emitted unversioned-symbol warnings. Graphics, input, audio and full gameplay remain untested with this build. The compliance work precedes any pull request.

## Requirements and inputs

Use a Linux build environment with Python 3.9 or later, `ar`, CMake, pkg-config, Clang for bindgen, a stable Rust toolchain with the `aarch64-unknown-linux-gnu` target, and an external AArch64 GNU cross toolchain. The current bindgen include path expects GCC 13.2.1 in that toolchain. The offline Cargo build also needs the locked dependencies in its cache. Supply the clean Ruffle checkout at commit `ddb9a7c16792378837d95d62ee69927015882c6f`; the build script refuses a different or dirty checkout.

```sh
python3 fetch-focal-sysroot.py --output /private/focal
export DDD_PM_SYSROOT=/private/focal/sysroot
export DDD_PM_TOOLCHAIN=/private/aarch64-gnu-toolchain
export DDD_PM_FREETYPE_CRATE=/private/cache/freetype-sys-0.23.0.crate
export DDD_PM_FREETYPE_WORK=/private/freetype-build
bash build-freetype.sh
export DDD_PM_SOURCE=/private/ruffle
export CARGO_TARGET_DIR=/private/ruffle-focal-target
bash build-focal-runtime.sh
```

The fetcher requires a new output directory. It downloads Ubuntu indexes and packages over HTTPS, checks index hashes against the downloaded InRelease files and package hashes against those indexes, and records the selected packages. It does not independently verify the InRelease signatures. It extracts selected files into the private sysroot without running package scripts. It supplies a `libgcc_s.so` linker alias so the GCC 13.2 toolchain does not inject a newer glibc dependency.

Focal's FreeType is too old for this build. `build-freetype.sh` verifies the pinned `freetype-sys` 0.23.0 crate and builds its FreeType 2.13.2 source into the private sysroot. Its work directory must be new. The runtime script uses the cross-linker wrappers, locked offline Cargo dependencies and two build jobs. Output stays in the supplied private target directory.
