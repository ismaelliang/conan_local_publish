#!/bin/bash

# Conan Server Stop Script
# This script stops the local Conan server

set -e

# Configuration
CONAN_SERVER_DIR="/opt/conan_server"
PID_FILE="$CONAN_SERVER_DIR/server.pid"

echo "=== Stopping Local Conan Server ==="

# Check if PID file exists
if [ ! -f "$PID_FILE" ]; then
    echo "⚠️  PID file not found: $PID_FILE"
    echo "Server might not be running or was started manually"
    
    # Try to find conan_server process
    CONAN_PIDS=$(pgrep -f "conan_server" || true)
    if [ -n "$CONAN_PIDS" ]; then
        echo "Found conan_server processes: $CONAN_PIDS"
        echo "Killing all conan_server processes..."
        sudo pkill -f "conan_server"
        echo "✅ All conan_server processes terminated"
    else
        echo "ℹ️  No conan_server processes found"
    fi
    exit 0
fi

# Read PID from file
SERVER_PID=$(cat "$PID_FILE")

# Check if process is running
if ps -p "$SERVER_PID" > /dev/null 2>&1; then
    echo "🛑 Stopping Conan server (PID: $SERVER_PID)..."
    kill "$SERVER_PID"
    
    # Wait for process to terminate
    for i in {1..10}; do
        if ! ps -p "$SERVER_PID" > /dev/null 2>&1; then
            echo "✅ Conan server stopped successfully"
            break
        fi
        echo "Waiting for server to stop... ($i/10)"
        sleep 1
    done
    
    # Force kill if still running
    if ps -p "$SERVER_PID" > /dev/null 2>&1; then
        echo "⚠️  Force killing server..."
        kill -9 "$SERVER_PID"
        echo "✅ Server force stopped"
    fi
else
    echo "ℹ️  Process $SERVER_PID is not running"
fi

# Clean up PID file
rm -f "$PID_FILE"
echo "🧹 Cleaned up PID file"
