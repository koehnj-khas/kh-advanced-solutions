#!/bin/sh
# Static build: copy site files into public/ and decode text-encoded binaries from media/src/.
# (Moved out of vercel.json because buildCommand is limited to 256 characters.)
set -e
mkdir -p public/media
cp -r *.html *.css *.js *.svg *.png *.txt *.xml images public/
cat media/src/mp4.b64.part* | base64 -d > public/media/equipment-desk-50s-v1.mp4
base64 -d media/src/poster.jpg.b64 > public/media/equipment-desk-poster-v1.jpg
for f in media/src/labor-desk-*.webp.b64; do
  base64 -d "$f" > "public/media/$(basename "$f" .b64)"
done
