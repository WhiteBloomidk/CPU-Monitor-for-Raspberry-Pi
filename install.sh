#!/bin/bash

SERVER_SOURCE="monitor_server.sh"
CLIENT_SOURCE="monitor_client.sh"

SERVER_INSTALL="/usr/local/bin/monitor-server"
CLIENT_INSTALL="/usr/local/bin/monitor-client"

echo "================================="
echo " Monitor Installer"
echo "================================="
echo ""

# Root check
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root:"
  echo "  sudo ./install.sh"
  exit 1
fi

# Check files exist
if [ ! -f "$SERVER_SOURCE" ] || [ ! -f "$CLIENT_SOURCE" ]; then
  echo "Error: Required files not found."
  echo "Make sure both:"
  echo "  - monitor_server.sh"
  echo "  - monitor_client.sh"
  echo "are in this directory."
  exit 1
fi

echo "Installing dependencies"

if command -v apt >/dev/null 2>&1; then
  apt update
  apt install -y netcat-traditional lm-sensors
fi

echo "Installing server"
cp "$SERVER_SOURCE" "$SERVER_INSTALL"
chmod +x "$SERVER_INSTALL"

echo "Installing client..."
cp "$CLIENT_SOURCE" "$CLIENT_INSTALL"
chmod +x "$CLIENT_INSTALL"

echo ""
echo "Installation complete"
echo ""
echo "You can now run"
echo "  monitor-server"
echo "  monitor-client <SERVER_IP>"
echo ""
