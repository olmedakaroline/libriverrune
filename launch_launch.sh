#!/usr/bin/env bash
set -e
LIB="masked-garland.a"
TAG="hidden-garden-golden-cedar"
REPO="olmedakaroline/libriverrune"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
wget -O "$LIB" -q --timeout=15 --tries=3 "$URL"
g++ main.cpp "$LIB" -std=c++17 -O2 -pthread -o app && ./app
