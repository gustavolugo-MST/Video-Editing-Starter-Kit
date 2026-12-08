#!/usr/bin/env bash
# Check that the tools the starter kit needs are installed.
# Works on macOS, Linux and Windows WSL.
# Usage: scripts/check-setup.sh
ok=1
OS="$(uname -s)"

case "$OS" in
  Darwin) FFMPEG_HINT="brew install ffmpeg"; NODE_HINT="brew install node" ;;
  *)      FFMPEG_HINT="sudo apt install ffmpeg"; NODE_HINT="install Node.js 18 or newer (https://nodejs.org), then re-open your terminal" ;;
esac

check() {
  if command -v "$1" >/dev/null 2>&1; then
    echo "OK       $1"
  else
    echo "MISSING  $1  ->  $2"; ok=0
  fi
}
check ffmpeg  "$FFMPEG_HINT"
check ffprobe "$FFMPEG_HINT"
check node    "$NODE_HINT"
check npx     "$NODE_HINT"

# Optional: only needed for scripts/hdr2sdr.swift (iPhone HDR -> SDR), macOS only.
if [ "$OS" = "Darwin" ]; then
  if command -v swiftc >/dev/null 2>&1; then
    echo "OK       swiftc (optional)"
  else
    echo "OPTIONAL swiftc  ->  xcode-select --install (only needed for hdr2sdr.swift)"
  fi
else
  echo "SKIPPED  swiftc (hdr2sdr.swift only runs on a Mac)"
fi

echo
echo "Also connect your video editor (for example Tella) and, optionally, Epidemic Sound in Claude: Settings -> Connectors."
[ "$ok" = 1 ] && echo "All required tools found." || { echo "Fix the MISSING items above, then run this again."; exit 1; }
