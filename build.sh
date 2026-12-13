#!/bin/bash

# rsync --recursive --exclude='*.part' --exclude='*.html' --delete src/* public
# rsync is not available in v3 build env any more:
rm -rf public
mkdir -p public
tar --exclude='*.part' --exclude='*.html' -cf - -C src . | tar -xf - -C public

pushd src
find . -name '*.html' -exec sh -c 'cpp -P -w -D_THISYEAR_=$(date +%Y) $1 > ../public/$1' sh {} \;
popd
