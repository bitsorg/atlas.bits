package: defaults-atlas
version: v1

# ATLAS overlay on stacks.bits (--defaults atlas::gcc15::opt): release tracking and
# the LCG_110 _ATLAS_10 deltas. The LCG postfix and platform live on lcg-view and
# atlasexternals, so the LCG externals keep stacks' hashes.
  
requires:
  - stacks.bits

variables:
  # Also declared in stacks.bits' defaults-release.sh, and needed here as well:
  # the provider overrides below are expanded on the FIRST defaults pass, before
  # stacks.bits is on BITS_PATH, and an unresolved %(...)s there is fatal. This
  # overlay comes later in the chain, so these are the values that take effect —
  # keep them in step with the base.
  #   release        where this publishes: the CVMFS {release} path segment
  #   lcg_branch     the recipe pool, the release's unless set
  #   stacks_branch  the policy layer, trunk unless set
  # All export: false, so a --set of them stays out of env. That makes `release`
  # hash-neutral — except for lcg-view, whose version_from: release makes the
  # release its version. `lcg_branch` and `stacks_branch` do move hashes, each
  # through the text it selects: recipes for one, this base's env: and
  # package_family for the other.
  # Branch dev: Athena on lcg.bits dev.
  release:
    value: dev
    export: false
  lcg_branch:
    value: LCG_110c
    export: false
  stacks_branch:
    value: main
    export: false
  # Athena ref, --set athena_release=release/25.0.75 (or main, a commit); it also
  # picks atlasexternals. Not exported: a change rebuilds only athena and atlasexternals.
  athena_release:
    value: "release/25.0.81"
    export: false

# The ATLAS CVMFS namespace and layout are in cvmfs.yaml.

# ===== LCG_110 _ATLAS_10 externals deltas (base lcg.bits + these) =====
overrides:
  # Recipe pool and policy layer, each at the branch its own variable names.
  lcg.bits:
    tag: "%(lcg_branch)s"
  stacks.bits:
    tag: "%(stacks_branch)s"

  # Straight version pins (recipe present, no patch coupling):
  # The tarball is named by the author tag, ATLASOTF-08-17.
  compilebox:
    version: "08.17"
    tag: "08.17"
    sources:
      - https://lcgpackages.web.cern.ch/tarFiles/sources/MCGeneratorsTarFiles/compilebox-ATLASOTF-08-17.tar.gz
  herwig3:
    version: "7.3.0p1"
  sherpa:
    version: "3.0.4"
  sherpa-openmpi:
    version: "3.0.4.openmpi3"
    tag: "3.0.4.openmpi3"
    sources:          # the recipe names its tarball literally
      - https://lcgpackages.web.cern.ch/tarFiles/sources/MCGeneratorsTarFiles/sherpa-v3.0.4.tar.gz
  superchic:
    version: "5.7.3"
  thep8i:
    version: "2.0.6"
  # LCG_110c's recipes name these tarballs literally, so the pins name them too.
  superchic:
    version: "5.7.3"
    sources:
      - https://lcgpackages.web.cern.ch/tarFiles/sources/MCGeneratorsTarFiles/superchic-v5.7.3.tar.gz
  yoda:
    version: "2.1.4"          # lcg.bits carries the gated 2.1.4 patch
    sources:
      - https://lcgpackages.web.cern.ch/tarFiles/sources/MCGeneratorsTarFiles/YODA-2.1.4.tar.gz
  xrootd:
    version: "6.1.1"          # ATLAS pins 6.1.1 over base-110 6.0.3

  # LCG label 429.2 is the 6.4.28 source the recipe already downloads.
  pythia6:
    version: "429.2"
    tag: "429.2"

  # Already the ATLAS values on LCG_110; pinned in case the base drifts:
  cppcheck:
    version: "2.20.0"
  rivet:
    version: "4.1.4"
  thepeg:
    version: "2.3.0"
  vbfnlo:
    version: "3.0"

  # CUDA for gcc15 (gcc14 would need 12.8.1); the lcg.bits recipes do not build these yet.
  cuda:
    version: "13.3.1"         # recipe currently 12.4
  cudnn:
    version: "9.20.0.48"      # recipe currently 8.2.4.15 (major bump)
    tag: "9.20.0.48"

  # ATLAS-patched generators; lcg.bits carries the version-gated patches.
  epos4:
    version: "4.0.3.atlas3"   # epos4-4.0.3.atlas3.patch present (version-gated)
    tag: "4.0.3.atlas3"
  hijing:
    version: "1.383bs.2.atlas20260625"   # hijing-1.383bs.2.atlas20260625.patch present (gated)
    tag: "1.383bs.2.atlas20260625"
  # lcg.bits now carries plain 2.3.0, as lcgcmake's generators do; ATLAS keeps
  # the patched 2.2.4.atlas1, whose patch the recipe gates by version. The
  # tarball name does not follow the version here, so it is named too.
  recola:
    version: "2.2.4.atlas1"
    tag: "2.2.4.atlas1"
    sources:
      - https://lcgpackages.web.cern.ch/tarFiles/sources/MCGeneratorsTarFiles/recola2-2.2.4.tar.gz

  # The 3.8.1 tarball; the recipe's 3.8.1.atlas2 patch applies by version.
  madgraph5amc:
    version: "3.8.1.atlas2"
    tag: "3.8.1.atlas2"
    sources:
      - https://lcgpackages.web.cern.ch/tarFiles/sources/MCGeneratorsTarFiles/MG5_aMC_v3.8.1.tar.gz

  # _ATLAS_10 lists atlas2, but no atlas2 patch exists anywhere yet.
  tauolacpp:
    version: "1.1.9.atlas1"

  # Not in lcg.bits yet: jax_cuda12_plugin, jax_cuda12_pjrt.

disable:
  - R
  - rpy2
  - DD4hep          # AthenaExternals builds GeoModel itself; ATLAS drops LCG DD4hep
  - acts            # AthenaExternals builds its own ACTS (v47.6.1)
  - onnxruntime
  - tf2onnx

---
