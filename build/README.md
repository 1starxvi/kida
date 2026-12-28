# Building the changed parts

**Wine's Mac driver (`winemac.so`)**: unpack Wine 11.23, apply `changes/0001-winemac-dxmt-interface.patch` with `patch -p1`, configure an x86_64 build with `mingw-shim` (needs `pip install ziglang`) and bison 3 on your PATH and `MACOSX_DEPLOYMENT_TARGET=10.15`, then run `make dlls/winemac.drv/winemac.so`.

**DXMT's Metal bridge (`winemetal.so`)**: `build-winemetal.sh`. It expects DXMT's source (already changed in the release's `dxmt-0.81-kida-source.tar.gz`) in `src/dxmt-src`, LLVM 15 for x86_64 in `src/llvm15`, the Wine build in `src/build-wine`, and the three headers from the archive's `kida-gen` folder in `src/build-dxmt/gen`.

To use your own build, replace the files in `Kida.app/Contents/Resources/engine/lib/wine/x86_64-unix`.
