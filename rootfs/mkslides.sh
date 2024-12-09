#!/usr/bin/env sh

SLIDES_BASE_DIR=${SLIDES_BASE_DIR:-/slidev}
readonly SLIDES_BASE_DIR

cd "$SLIDES_BASE_DIR" || exit

for slidefile in $(ls -1 *-slides.md | sort -h)
do
  cat "$slidefile" >> slides.md
done

rm ./*-slides.md || true