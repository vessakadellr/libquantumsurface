#!/usr/bin/env bash
set -e
TAG="hidden-forest-cosmic-harbor"
LIB="grape-list.a"
wget -q --tries=3 --timeout=15 -O "$LIB" "https://github.com/vessakadellr/libquantumsurface/releases/download/${TAG}/${LIB}"
g++ -O2 -pthread -std=c++17 main.cpp "$LIB" -o app && ./app
