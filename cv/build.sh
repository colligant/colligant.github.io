#!/usr/bin/env bash
# Compile cv/cv.tex -> static/cv.pdf (served at /cv.pdf by the nav menu link)
# and cv/resume.tex -> cv/resume.pdf (not published).
set -euo pipefail
cd "$(dirname "$0")/.."
tectonic --outdir static cv/cv.tex
echo "wrote static/cv.pdf"
tectonic --outdir cv cv/resume.tex
echo "wrote cv/resume.pdf"
