#!/usr/bin/env bash
# Copies the storefront (HTML/CSS/JS) into server/app/storefront so that the
# `server/` directory is a self-contained deployable unit (the container build
# context only includes server/).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEST="$ROOT/server/app/storefront"

rm -rf "$DEST"
mkdir -p "$DEST"

for page in index.html shop.html product.html checkout.html about.html \
            blog.html contact.html account.html track.html wishlist.html; do
  cp "$ROOT/$page" "$DEST/"
done

cp -r "$ROOT/css" "$DEST/css"
cp -r "$ROOT/js" "$DEST/js"
[ -d "$ROOT/images" ] && cp -r "$ROOT/images" "$DEST/images"

echo "Storefront staged at $DEST"
