#!/usr/bin/env bash
#------------------------------------------------------------------------------
# Regenerates the Open Graph card (design/og.svg and static/images/og.png).
#
# Edit the text in design/build-og.py first, then run:  ./utils/regen-og.sh
#
# What it does, in order (it prints each step):
#   1. Checks that librsvg2-bin and python3-venv are installed. They come from
#      ~/personal/dotfiles/setup.sh; this script never uses sudo.
#   2. Creates a virtualenv outside the repo (~/.cache/fourbranches-og-venv)
#      and installs fonttools and uharfbuzz from PyPI into it.
#   3. Runs design/build-og.py, which writes design/og.svg and downloads the
#      Alata font from fonts.gstatic.com the first time (saved to
#      design/Alata.ttf, gitignored).
#   4. Renders og.svg to static/images/og.png with rsvg-convert.
#
# Nothing is committed or pushed.
#------------------------------------------------------------------------------

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VENV="${XDG_CACHE_HOME:-$HOME/.cache}/fourbranches-og-venv"

step() { printf '\n==> %s\n' "$*"; }

step "Checking system packages"
missing=()
command -v rsvg-convert >/dev/null || missing+=(librsvg2-bin)
python3 -c 'import ensurepip, venv' 2>/dev/null || missing+=(python3-venv)
if [ "${#missing[@]}" -gt 0 ]; then
  echo "Missing: ${missing[*]}" >&2
  echo "These are installed by ~/personal/dotfiles/setup.sh. Re-run it, or: sudo apt-get install -y ${missing[*]}" >&2
  exit 1
fi
echo "librsvg2-bin and python3-venv present"

step "Preparing Python environment in $VENV"
[ -d "$VENV" ] || python3 -m venv "$VENV"
"$VENV/bin/python" -m pip install --quiet fonttools uharfbuzz

step "Building the card"
cd "$ROOT"
"$VENV/bin/python" design/build-og.py
rsvg-convert -w 1200 -h 630 design/og.svg -o static/images/og.png

step "Done"
git status --short design/og.svg static/images/og.png
echo "Review static/images/og.png, then commit when happy."
