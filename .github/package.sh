#!/bin/bash
set -euo pipefail
ext=""
if [[ -n "${MSYSTEM:-}" ]]; then ext=".exe"; fi
out=package
mkdir "$out"
cp README.md LICENSE "$out/"
meson setup build --buildtype=release
meson compile -C build -j 3
cp "build/OpenRiichi$ext" "$out/"
cp -r bin/Data "$out/"
font=https://raw.githubusercontent.com/notofonts/noto-cjk/f8d157532fbfaeda587e826d4cd5b21a49186f7c/Serif
curl --retry 3 -fsSL "$font/OTC/NotoSerifCJK-Bold.ttc" -o "$out/Data/Fonts/NotoSerifCJK-Bold.ttc"
curl --retry 3 -fsSL "$font/LICENSE" -o "$out/Data/Fonts/OFL.txt"
test "$(wc -c < "$out/Data/Fonts/NotoSerifCJK-Bold.ttc")" -gt 1000000
cp Engine/LICENSE "$out/Engine-LICENSE"
if [[ -n "$ext" ]]; then
  # SDL2-compat loads SDL3 at runtime, outside the static import table.
  cp "$MINGW_PREFIX/bin/SDL3.dll" "$out/"
  ldd "$out/"*.exe "$out/SDL3.dll" > deps.txt
  cat deps.txt
  if grep -q 'not found' deps.txt; then exit 1; fi
  cp -r "$MINGW_PREFIX/share/licenses" "$out/licenses"
  while read -r lib; do
    cp -L "$lib" "$out/"
  done < <(awk '/=> \/ucrt64\//{print $3}' deps.txt | sort -u)
  test -f "$out/SDL2.dll"
  mkdir -p "$out/share/glib-2.0"
  cp -r "$MINGW_PREFIX/share/glib-2.0/schemas" "$out/share/glib-2.0/"
  if [[ -d "$MINGW_PREFIX/etc/fonts" ]]; then
    mkdir -p "$out/etc"
    cp -r "$MINGW_PREFIX/etc/fonts" "$out/etc/"
  fi
  pacman -Q > "$out/packages.txt"
else
  ldd "$out/OpenRiichi" > deps.txt
  if grep -q 'not found' deps.txt; then cat deps.txt; exit 1; fi
fi
mv "$out" OpenRiichi-desktop
