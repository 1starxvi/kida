# Building the changed parts

**Wine's Mac driver (`winemac.so`)**: unpack Wine 11.23, apply `changes/0001-winemac-dxmt-interface.patch` with `patch -p1`, configure an x86_64 build with `mingw-shim` (needs `pip install ziglang`) and bison 3 on your PATH and `MACOSX_DEPLOYMENT_TARGET=10.15`, then run `make dlls/winemac.drv/winemac.so`.

**Wine's controller driver (`winebus.so`)**: in the same build, apply `changes/0004-winebus-controller-layouts.patch` with `patch -p1` and run `make dlls/winebus.sys/winebus.so CFLAGS='-O2 -g0 -DHAVE_SDL_H -DSONAME_LIBSDL2=\"libSDL2-2.0.0.dylib\" -I/opt/homebrew/include/SDL2' LDFLAGS='-Wl,-rpath,@loader_path/../../'` (needs the SDL2 headers).

**DXMT's Metal bridge (`winemetal.so`)**: `build-winemetal.sh`. It expects DXMT's source (already changed in the release's `dxmt-0.81-kida-source.tar.gz`) in `src/dxmt-src`, LLVM 15 for x86_64 in `src/llvm15`, the Wine build in `src/build-wine`, and the three headers from the archive's `kida-gen` folder in `src/build-dxmt/gen`.

To use your own build, replace the files in `Kida.app/Contents/Resources/engine/lib/wine/x86_64-unix`.
