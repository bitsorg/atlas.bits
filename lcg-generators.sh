package: lcg-generators
description: ATLAS LCG generators (top-level), seeded from LCG_110_ATLAS_5 (x86_64-el9-gcc15-opt), plus ggxy (_ATLAS_10)
version: "1"
license: Apache-2.0
requires:
  - lcg.bits
  - CMake
  - apfel
  - "compilebox:(?!aarch64)"   # as lcgcmake: no compilebox (nor ggxy) on aarch64
  - contur
  - crmc
  - epos4
  - evtgen
  - "ggxy:(?!aarch64)"   # _ATLAS_10, for compilebox 08.17; not on aarch64, as lcgcmake
  - herwig3
  - hijing
  - hto4l
  - hydjet
  - pepper_kokkos
  - prophecy4f
  - pyquen
  - pythia6
  - SFGen
  - sherpa
  - sherpa-openmpi
  - starlight
  - superchic
  - thep8i
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
---
