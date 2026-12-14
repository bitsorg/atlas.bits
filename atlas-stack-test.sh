package: atlas-stack-test
version: "1"
description: ATLAS's stack test - Athena's HelloWorld job, serial and with two threads (bits build --run-tests)
requires:
  - Athena
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"   # the stack's libstdc++, also when the packages it tests are reused
  - CMake4
license: Apache-2.0
---
#!/bin/bash -e
##############################
. $(bits-include BitsRecipe)
##############################
MODULE_OPTIONS="--none"
##############################
function Prepare() { true; }   # no sources: the stack it tests is its requirements

# Under bits build --run-tests only: athena.py's HelloWorld (as README and setupATLAS.sh
# run it: AthenaExternals' and Athena's setup.sh on the LCG base), each a ctest test.
# Its hash changes with any package of the stack, so it is tested again whenever one does.
function UnitTest() {
  [ -n "${BITS_RUN_TESTS:-}" ] || return 0
  mkdir -p stack && cat > stack/CMakeLists.txt << 'STACK' &&
cmake_minimum_required(VERSION 3.16)
project(AtlasStackTest NONE)
enable_testing()
add_test(NAME HelloWorld COMMAND athena.py AthExHelloWorld/HelloWorldConfig.py)
add_test(NAME HelloWorldMT COMMAND athena.py --threads=2 AthExHelloWorld/HelloWorldConfig.py)
STACK
  ( export LCG_RELEASE_BASE="${LCG_RELEASE_BASE:?}" &&
    . "${ATLASEXTERNALS_ROOT:?}/setup.sh" && . "${ATHENA_ROOT:?}/setup.sh" &&
    export PATH="${CMAKE4_ROOT:?}/bin:$PATH" &&
    cmake -S stack -B stack/build &&
    ctest --test-dir stack/build --output-on-failure --no-tests=error --timeout "${BITS_TEST_TIMEOUT:-1500}" \
      ${BITS_TEST_RESULTS:+--output-junit "$BITS_TEST_RESULTS/junit.xml"} )
}
