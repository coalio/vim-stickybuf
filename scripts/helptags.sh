#!/usr/bin/env sh
# Generate doc/tags for :help stickybuf
# Run from repo root: ./scripts/helptags.sh

set -e
root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

if [ ! -d doc ] || [ ! -f doc/stickybuf.txt ]; then
  echo "doc/stickybuf.txt not found" >&2
  exit 1
fi

# Use Vim to generate helptags (compatible with Vim and Neovim)
if command -v vim >/dev/null 2>&1; then
  vim -u NONE -e -c "set rtp+=$root" -c "helptags $root/doc" -c "quit"
elif command -v nvim >/dev/null 2>&1; then
  nvim -u NONE -e -c "set rtp+=$root" -c "helptags $root/doc" -c "quit"
else
  echo "vim or nvim required to generate helptags" >&2
  exit 1
fi

echo "Generated $root/doc/tags"
