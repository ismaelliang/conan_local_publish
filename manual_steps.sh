#!/bin/bash

# Manual Steps Demo for Local Directory Approach
# This script shows the manual steps you can run one by one

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=== Manual Steps for Conan Local Directory Demo ==="
echo ""
echo "You can run these commands step by step:"
echo ""

echo "Step 1: Build and cache ProjectA"
echo "cd $SCRIPT_DIR/ProjectA"
echo "conan create ."
echo "cd .."
echo ""

echo "Step 2: Build ProjectB using cached A"
echo "cd $SCRIPT_DIR/ProjectB"
echo "rm -rf build"
echo "conan install . --output-folder=build --build=missing"
echo "cmake -B build -S . -DCMAKE_TOOLCHAIN_FILE=build/conan_toolchain.cmake -DCMAKE_BUILD_TYPE=Release"
echo "cmake --build build"
echo "cd .."
echo ""

echo "Step 3: Run ProjectB"
echo "./ProjectB/build/bin/B"
echo ""

echo "Optional: Check what's in your Conan cache"
echo "conan list"
echo "conan list 'A/*'"
echo ""

echo "=== OR use the automated script ==="
echo "./build_local.sh"
echo ""

# Ask if user wants to run the steps automatically
read -p "Do you want to run these steps automatically? (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Running automated build..."
    exec "$SCRIPT_DIR/build_local.sh"
fi
