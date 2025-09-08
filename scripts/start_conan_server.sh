#!/bin/bash

# Conan Server Startup Script
# This script starts a local Conan server for development

set -e

# Configuration
CONAN_SERVER_PORT=9300
CONAN_SERVER_DIR="/opt/conan_server"
CONAN_DATA_DIR="$CONAN_SERVER_DIR/data"

echo "=== Starting Local Conan Server ==="

# Check if conan_server command exists
if ! command -v conan_server &> /dev/null; then
    echo "❌ conan_server command not found!"
    echo "Please install conan_server:"
    echo "  pip install conan_server"
    exit 1
fi

# Create server directory if it doesn't exist
if [ ! -d "$CONAN_DATA_DIR" ]; then
    echo "📁 Creating Conan server directory: $CONAN_DATA_DIR"
    sudo mkdir -p "$CONAN_DATA_DIR"
    sudo chmod 755 "$CONAN_DATA_DIR"
fi

# Check if port is already in use
if netstat -tuln | grep ":$CONAN_SERVER_PORT " > /dev/null; then
    echo "⚠️  Port $CONAN_SERVER_PORT is already in use!"
    echo "Checking if it's a Conan server..."
    if curl -s "http://localhost:$CONAN_SERVER_PORT/v1/ping" &> /dev/null; then
        echo "✅ Conan server is already running on port $CONAN_SERVER_PORT"
        exit 0
    else
        echo "❌ Port $CONAN_SERVER_PORT is occupied by another service"
        exit 1
    fi
fi

# Start the Conan server
echo "🚀 Starting Conan server on port $CONAN_SERVER_PORT..."
echo "📂 Server directory: $CONAN_SERVER_DIR"

# Start server in background
nohup conan_server --port "$CONAN_SERVER_PORT" --server-dir "$CONAN_SERVER_DIR" > "$CONAN_SERVER_DIR/server.log" 2>&1 &
SERVER_PID=$!

# Save PID for later cleanup
echo $SERVER_PID > "$CONAN_SERVER_DIR/server.pid"

# Wait a moment for server to start
sleep 3

# Check if server started successfully
if curl -s "http://localhost:$CONAN_SERVER_PORT/v1/ping" &> /dev/null; then
    echo "✅ Conan server started successfully!"
    echo "🌐 Server URL: http://localhost:$CONAN_SERVER_PORT"
    echo "📄 Log file: $CONAN_SERVER_DIR/server.log"
    echo "🔄 PID: $SERVER_PID (saved to $CONAN_SERVER_DIR/server.pid)"
    echo ""
    echo "To stop the server, run:"
    echo "  ./scripts/stop_conan_server.sh"
else
    echo "❌ Failed to start Conan server!"
    echo "Check the log file: $CONAN_SERVER_DIR/server.log"
    exit 1
fi
