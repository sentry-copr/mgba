#!/bin/bash

name="mgba"
version="0.10.0"
url="https://github.com/mgba-emu/mgba/archive/${version}.tar.gz"

nonfree_tarball="${name}-${version}.tar.gz"
free_tarball="${name}-${version}-clean.tar.gz"

OWD=$(pwd)
TEMP_DIR=$(mktemp -d)

function cleanup {
  rm -rf $TEMP_DIR
}

trap cleanup EXIT

cd $TEMP_DIR

wget "$url" -O "${nonfree_tarball}"

echo "unpacking ${nonfree_tarball}"
tar xf "${nonfree_tarball}"

echo "cleaning up"
# discord-rpc contains RapidJSON which is partially licensed under the JSON license
rm -rf "${name}-${version}/src/third-party/discord-rpc"

# remove bundled libraries that are provided by fedora
rm -rf "${name}-${version}/src/third-party/libpng" \
       "${name}-${version}/src/third-party/lzma" \
       "${name}-${version}/src/third-party/sqlite3" \
       "${name}-${version}/src/third-party/zlib"

echo "repacking as ${free_tarball}"
tar cf "${free_tarball}" "${name}-${version}"

mv "${free_tarball}" "$OWD"
