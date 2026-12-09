#!/bin/bash

set -e

echo "Installing Flutter..."
# Download Flutter for Linux (Vercel runs on Linux)
mkdir -p $HOME/.flutter
cd $HOME/.flutter

# Check if Flutter is already installed
if [ ! -d "flutter" ]; then
  echo "Downloading Flutter SDK..."
  curl -L https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.24.0-stable.tar.xz -o flutter.tar.xz
  tar xf flutter.tar.xz
  rm flutter.tar.xz
fi

export PATH=$PATH:$HOME/.flutter/flutter/bin

# Verify Flutter installation
flutter --version

echo "Getting Flutter dependencies..."
cd /vercel/path0
flutter pub get

echo "Building Flutter web app..."
flutter build web --release --web-renderer html

echo "Build completed!"
ls -la build/web/
