#!/bin/zsh
# Builds x86_64 winemetal.so (DXMT's shader translator + Metal bridge) without meson or Xcode.
# gen/*.h are DXMT's own precompiled helper shaders, taken from the official 0.81 release.
set -e; R=${0:A:h:h}; D=$R/src/dxmt-src; B=$R/src/build-dxmt; L=$R/src/llvm15; W=$R/src/build-wine; mkdir -p $B/obj; cd $D
C=(-arch x86_64 -O2 -DNDEBUG -fblocks -mmacosx-version-min=14.0 -DDXMT_PAGE_SIZE=4096 -w -Iinclude -Ilibs -Iinclude/native/windows -Iinclude/native/directx)
X=($C -std=c++20 -I$L/include -I$B/gen -Isrc/airconv -fno-exceptions -funwind-tables -fno-rtti -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS)
P=($C -std=c++20)
for f in src/airconv/*.cpp src/airconv/nt/*.cpp src/airconv/transforms/*.cpp libs/DXBCParser/*.cpp; do
  [[ $f == *airconv_cli.cpp ]] && continue
  o=$B/obj/${f//\//_}.o
  [[ $o -nt $f && -z $FORCE ]] && continue
  if [[ $f == libs/* ]]; then clang++ $P -c $f -o $o & else clang++ $X -c $f -o $o & fi
  while (( ${#jobstates} >= 8 )); do sleep 0.1; done
done
wait
for f in winemetal_unix cache ahead; do clang $C -Iinclude -Isrc/airconv -Isrc/winemetal -ObjC -c src/winemetal/unix/$f.c -o $B/obj/$f.o; done
clang++ -arch x86_64 -mmacosx-version-min=14.0 -dynamiclib -o $B/winemetal.so $B/obj/*.o -L$L/lib $(grep -oE "'-lLLVM[A-Za-z0-9]+'" src/airconv/meson.build | tr -d "'") \
  -Wl,-install_name,@rpath/winemetal.so -Wl,-dead_strip -Wl,-rpath,@loader_path/ -Wl,-rpath,@loader_path/../../ $W/dlls/winemac.drv/winemac.so $W/dlls/ntdll/ntdll.so \
  -weak_framework CoreFoundation -weak_framework Metal -framework MetalFX -weak_framework Foundation -weak_framework CoreGraphics -weak_framework QuartzCore -weak_framework ColorSync -weak_framework Cocoa -lsqlite3 -lz -lcurses -lxml2
strip -x $B/winemetal.so; codesign -f -s - $B/winemetal.so; ls -la $B/winemetal.so
