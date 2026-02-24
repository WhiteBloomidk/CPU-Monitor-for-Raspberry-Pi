#!/bin/bash

SERVER_INSTALL="/usr/local/bin/monitor-server"
CLIENT_INSTALL="/usr/local/bin/monitor-client"

echo "================================="
echo " Monitor Uninstaller"
echo "================================="
echo ""

# Root check
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root:"
  echo "  sudo ./uninstall.sh"
  exit 1
fi

REMOVED=false

if [ -f "$SERVER_INSTALL" ]; then
  rm "$SERVER_INSTALL"
  echo "Removed monitor-server"
  REMOVED=true
fi

if [ -f "$CLIENT_INSTALL" ]; then
  rm "$CLIENT_INSTALL"
  echo "Removed monitor-client"
  REMOVED=true
fi

if [ "$REMOVED" = false ]; then
  echo "Monitor Suite not found"
else
  echo ""
  echo "Uninstall complete"
fi

echo ""
