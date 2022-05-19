#!/bin/bash

name="mgba"
version="0.9.3"
url="https://github.com/mgba-emu/mgba/archive/${version}.tar.gz"

OWD=$(pwd)
TEMP_DIR=$(mktemp -d)

function cleanup {
  rm -rf $TEMP_DIR
}

trap cleanup EXIT

cd $TEMP_DIR

wget "$url" -O "unclean.tar.gz"

echo "unpacking"
tar xf "unclean.tar.gz"

echo "cleaning up"
# discord-rpc contains RapidJSON which is partially licensed under the JSON license
rm -rf "${name}-${version}/src/third-party/discord-rpc"

# remove bundled libraries that are provided by fedora
rm -rf "${name}-${version}/src/third-party/libpng" \
       "${name}-${version}/src/third-party/lzma" \
       "${name}-${version}/src/third-party/sqlite3" \
       "${name}-${version}/src/third-party/zlib"

echo "repacking"
tar cf "${name}-${version}.tar.gz" "${name}-${version}"

mv "${name}-${version}.tar.gz" "$OWD"