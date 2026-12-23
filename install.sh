#!/bin/bash
set -euo pipefail
echo "Версия для Mac ещё готовится. Сейчас студия ставится на Windows." >&2; exit 3
# install.sh project        makes the current folder a video project for Claude Code, Codex and Antigravity
# install.sh codex|claude|cursor|claude-desktop [studio]        connects one app for all folders
case "${1:-project}" in project|codex|claude|cursor|claude-desktop|setup) client=${1:-project} ;; *) echo "Use project, codex, claude, cursor, claude-desktop or setup" >&2; exit 2 ;; esac
export VM_PROJECT="${VM_PROJECT:-$PWD}"
if [ "$client" = project ]; then export VIDEO_MCP_WORKSPACE="$VM_PROJECT"; fi
[ "$(uname -s)" = Darwin ] || { echo "macOS only" >&2; exit 1; }
umask 077
if [ "$(sysctl -in hw.optional.arm64 2>/dev/null || true)" = 1 ] || [ "$(uname -m)" = arm64 ]; then
  arch=arm64
  sha=none
  encoder=a90e3db6a3fd35f6074b013f948b1aa45b31c6375489d39e572bea3f18336584
  probe=bb2db6f5d8cef919da12fbf592119a987202a8c060a886f3cab091f9cab90b64
else
  [ "$(uname -m)" = x86_64 ] || exit 2
  arch=x64
  sha=none
  encoder=ebdddc936f61e14049a2d4b549a412b8a40deeff6540e58a9f2a2da9e6b18894
  probe=fa3add0ce901f7241abe0dfc0155d958fc834aca3f8ce61f87cc712ae669c1e0
fi
release=v0.9.0
root="$HOME/.video-montage"
dir="$root/$release-$arch"
mkdir -p "$root"
fetch() {
  local src="$1" dest="$2" expected="$3"
  curl --proto '=https' --proto-redir '=https' --retry 3 -fsSL "$src" -o "$dest.part"
  local actual
  actual=$(shasum -a 256 "$dest.part" | cut -d' ' -f1)
  [ "$actual" = "$expected" ] || { echo "Checksum mismatch: $src" >&2; exit 1; }
  mv "$dest.part" "$dest"
}
if [ ! -d "$dir" ]; then
  echo "[1/4] Downloading Video Montage..."
  stage=$(mktemp -d "$root/.install.XXXXXXXX")
  fetch "https://github.com/ilyasazelkhanov-hash/video-montage/releases/download/$release/video-montage-mac-$arch.zip" "$stage/package.zip" "$sha"
  /usr/bin/unzip -q "$stage/package.zip" -d "$stage/app"
  chmod 700 "$stage/app/node"
  mv "$stage/app" "$dir"
  rm "$stage/package.zip"
  rmdir "$stage"
fi
cd "$dir"
echo "[2/4] Checking video tools..."
if ! ./node run.cjs setup > setup.log 2>&1; then
  if ! grep -q 'Install FFmpeg with libass' setup.log; then cat setup.log >&2; exit 1; fi
  echo 'Downloading portable FFmpeg and FFprobe...'
  base=https://github.com/eugeneware/ffmpeg-static/releases/download/b6.1.1
  mkdir -p media-tools
  fetch "$base/ffmpeg-darwin-$arch" media-tools/ffmpeg "$encoder"
  fetch "$base/ffprobe-darwin-$arch" media-tools/ffprobe "$probe"
  chmod 700 media-tools/ffmpeg media-tools/ffprobe
  ./node run.cjs setup > setup.log
fi
if [ "$client" = project ]; then
  echo "[3/4] Preparing the project folder..."
  echo "[4/4] Opening the studio panel, the film studio goes on downloading in the background..."
  exec ./node run.cjs project --start
fi
echo "Installed: $dir"
cat setup.log
if [ "${2:-}" = studio ]; then ./node run.cjs studio-setup; fi
if [ "$client" != setup ]; then ./node run.cjs connect "$client"; fi
