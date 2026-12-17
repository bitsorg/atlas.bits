package: CMake4
description: CMake 4, for ATLAS's own builds on a stack whose CMake is 3
# atlasexternals 2.1.99 (Athena 25.0.81) needs CMake 4.3 or newer; lcg.bits LCG_110c
# has 3.30.6 and recipes not ready for 4. This is lcg.bits' cmake.sh at dev's version,
# without its system check, under another name, and kept out of the release view,
# whose cmake stays the stack's. Goes when ATLAS moves to LCG_111, whose CMake is 4.
version: "4.4.3"
sbom: tool
view: false
source: https://gitlab.kitware.com/cmake/cmake
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/cmake-%(version)s.tar.gz
requires:
  - OpenSSL
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: BSD-3-Clause
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin"
##############################
# CMake must be built with its own bootstrap script (no `cmake` exists yet), so
# override the build steps to bootstrap + make. Build out-of-source from
# $SOURCEDIR so Prepare is a no-op (avoids copied headers colliding with build/).
function Prepare() { :; }

function Configure() {
  cat > build-flags.cmake <<EOF
SET(BUILD_TESTING OFF)
# ccmake's Curses dialog is not needed and drags in curses/tinfo.
SET(BUILD_CursesDialog FALSE CACHE BOOL "" FORCE)
EOF
  "$SOURCEDIR/bootstrap" --prefix="$INSTALLROOT" \
                         --init=build-flags.cmake \
                         ${JOBS:+--parallel=$JOBS}
}

function Make()        { make ${JOBS:+-j$JOBS}; }
function MakeInstall() { make install/strip; }
