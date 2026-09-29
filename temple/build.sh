#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MAIN_TEX="tjumain.tex"
MAIN_NAME="${MAIN_TEX%.tex}"

cd "$ROOT_DIR"

xelatex -interaction=nonstopmode -halt-on-error "$MAIN_TEX"
xelatex -interaction=nonstopmode -halt-on-error "$MAIN_TEX"

# Keep the final PDF and source files, remove common LaTeX intermediate files.
find "$ROOT_DIR" -type f \( \
  -name '*.aux' -o \
  -name '*.log' -o \
  -name '*.out' -o \
  -name '*.toc' -o \
  -name '*.thm' -o \
  -name '*.synctex.gz' -o \
  -name '*.fdb_latexmk' -o \
  -name '*.fls' -o \
  -name '*.bbl' -o \
  -name '*.blg' \
\) -delete

echo "Build finished: $ROOT_DIR/$MAIN_NAME.pdf"
