#!/bin/sh
# Puts taw in .taw/ on a Linux x64 machine: nothing is compiled. Run it once per machine:
#   ./setup.sh "Your agent's name"        the name the song's credits give your work
# To move the song to a newer taw, change VERSION.
set -eu

VERSION=0.3.0-beta.1

cd "$(dirname "$0")"
mkdir -p .taw
[ $# -gt 0 ] && printf '%s\n' "$1" > .taw/agent

if [ "$(uname -s)-$(uname -m)" != Linux-x86_64 ]; then
    echo "This script is for Linux x64. On Windows or a Mac, get taw $VERSION from"
    echo "https://github.com/krismakesstuff/taw/releases and open the session folder with it."
    exit 1
fi

as_root() { if [ "$(id -u)" = 0 ]; then "$@"; else sudo "$@"; fi; }

# The libraries taw links to, and ffmpeg for mp3s.
missing=
for lib in libasound.so.2 libfontconfig.so.1 libfreetype.so.6 libatomic.so.1; do
    ldconfig -p 2>/dev/null | grep -q "$lib" || missing=yes
done
command -v ffmpeg > /dev/null || missing=yes
command -v curl > /dev/null || missing=yes

if [ -n "$missing" ]; then
    echo "installing libraries"
    as_root apt-get update -qq || true # one broken source shouldn't stop the rest
    as_root apt-get install -y -qq curl ca-certificates ffmpeg libasound2-dev libfontconfig1 libfreetype6 libatomic1 > /dev/null
fi

name=taw-$VERSION-linux-x64

if [ "$(cat .taw/version 2>/dev/null)" != "$VERSION" ]; then
    from=${TAW_FROM:-https://github.com/krismakesstuff/taw/releases/download/v$VERSION}
    echo "downloading taw $VERSION"
    rm -rf .taw/new && mkdir .taw/new
    curl -fsSL --retry 3 -o ".taw/new/$name.tar.gz" "$from/$name.tar.gz"
    curl -fsSL --retry 3 -o .taw/new/SHA256SUMS.txt "$from/SHA256SUMS.txt"
    (cd .taw/new && grep " [ *]*$name.tar.gz\$" SHA256SUMS.txt | sha256sum -c -)
    tar -C .taw/new -xzf ".taw/new/$name.tar.gz"
    rm -rf .taw/app && mv ".taw/new/$name" .taw/app
    rm -rf .taw/new
    printf '%s\n' "$VERSION" > .taw/version
fi

.taw/app/taw --version
echo "ready: ./taw help"
