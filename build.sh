#!/bin/bash
# Builds the APT repository: ./build.sh <folder with .deb files> <output folder>
# Needs dpkg-dev and apt-utils (Debian/Ubuntu).
set -euo pipefail
cd "$(dirname "$0")"
debs=$(realpath "$1")
out=$(realpath -m "$2")

if ! compgen -G "$debs/*.deb" > /dev/null; then
    echo "error: no .deb files in $debs" >&2
    exit 1
fi

rm -rf "$out"
mkdir -p "$out/debs"
cp -r static/. "$out/"
cp "$debs"/*.deb "$out/debs/"

cd "$out"
release=$(mktemp)
# dpkg changes the capitalisation of this field; restore the documented one.
dpkg-scanpackages --multiversion debs | sed 's/^Sileodepiction:/SileoDepiction:/' > Packages
gzip -9nk Packages
bzip2 -9k Packages
xz -9k Packages
apt-ftparchive \
    -o APT::FTPArchive::Release::Origin=InfaFS \
    -o APT::FTPArchive::Release::Label=InfaFS \
    -o APT::FTPArchive::Release::Suite=stable \
    -o APT::FTPArchive::Release::Codename=ios \
    -o APT::FTPArchive::Release::Architectures=iphoneos-arm64 \
    -o APT::FTPArchive::Release::Components=main \
    -o APT::FTPArchive::Release::Description="Jailbreak tweaks by InfaFS" \
    release . > "$release"
install -m 644 "$release" Release
rm "$release"
