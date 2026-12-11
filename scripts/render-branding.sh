#!/usr/bin/env bash
# Render the branding SVGs to PNG at their exact intrinsic size, with no page margin.
# Requires Chromium (headless) and ImageMagick-free PNG output.
set -euo pipefail

cd "$(dirname "$0")/../assets/branding"

render() {
  local svg="$1" out="$2" w="$3" h="$4" bg="$5"
  local html
  html="$(mktemp --suffix=.html)"
  cat >"$html" <<EOF
<!doctype html>
<meta charset="utf-8">
<style>html,body{margin:0;padding:0;background:transparent}img{display:block}</style>
<img src="file://$(pwd)/$svg" width="$w" height="$h">
EOF
  chromium --headless=new --no-sandbox --disable-gpu --hide-scrollbars \
    --default-background-color="$bg" --window-size="$w,$h" \
    --screenshot="$out" "file://$html" >/dev/null 2>&1
  rm -f "$html"
  echo "rendered $out (${w}x${h})"
}

render rvr-banner-dark.svg  rvr-banner-dark.png  1600 420 0a0a0a
render rvr-banner-light.svg rvr-banner-light.png 1600 420 f7f7f5
render rvr-mark.svg         rvr-mark.png          256  256 00000000
render rvr-mark-inverse.svg rvr-mark-inverse.png  256  256 00000000
render rvr-mark-tile.svg    rvr-mark-tile.png     256  256 00000000
render rvr-lockup.svg       rvr-lockup.png        640  150 00000000
render rvr-lockup-inverse.svg rvr-lockup-inverse.png 640 150 0a0a0a
