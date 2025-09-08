#!/bin/bash

# Conan Remote Setup Script
# This script configures the local Conan remote

set -e

# Configuration
CONAN_SERVER_URL="http://localhost:9300"
REMOTE_NAME="local_server"

echo "=== Setting up Conan Remote ==="

# Check if conan command exists
if ! command -v conan &> /dev/null; then
    echo "❌ Conan command not found!"
    echo "Please install Conan:"
    echo "  pip install conan"
    exit 1
fi

# Check if server is running
if ! curl -s "$CONAN_SERVER_URL/v1/ping" &> /dev/null; then
    echo "❌ Conan server is not running at $CONAN_SERVER_URL"
    echo "Please start the server first:"
    echo "  ./scripts/start_conan_server.sh"
    exit 1
fi

# Remove existing remote if it exists
if conan remote list | grep -q "^$REMOTE_NAME:"; then
    echo "🔄 Removing existing remote '$REMOTE_NAME'..."
    conan remote remove "$REMOTE_NAME"
fi

# Add the local remote
echo "➕ Adding local Conan remote..."
conan remote add "$REMOTE_NAME" "$CONAN_SERVER_URL"

# List all remotes to confirm
echo ""
echo "✅ Conan remotes configured:"
conan remote list

echo ""
echo "🎉 Setup completed! You can now use the local Conan server."
