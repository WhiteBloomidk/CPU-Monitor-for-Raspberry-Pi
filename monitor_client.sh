#!/bin/bash

printf "\033[?25l"
clear

while true; do
  tput cup 0 0

  echo "=========================================="
  echo "           TEMPERATURE MONITOR"
  echo "=========================================="
  echo ""

  # Get local IP
  IP=$(hostname -I 2>/dev/null | awk '{print $1}')
  IP=${IP:-"IP not found. Might be firewall."}

  # Get CPU temperature (works on most Linux systems)
  TEMP=$(sensors 2>/dev/null | grep -i 'cpu' | head -n1 | awk '{print $2}')
  
  # fallback temperature method
  if [ -z "$TEMP" ]; then
    TEMP=$(cat /sys/class/thermal/thermal_zone0/temp 2>/dev/null)
    TEMP=$(awk -v t="$TEMP" 'BEGIN{printf "%.1fC", t/1000}')
  fi

  TEMP=${TEMP:-"Temp not available, check the sensors and make sure the server is running"}

  echo " Your local IP : $IP"
  echo " CPU Temp  : $TEMP"

  echo ""
  echo "------------------------------------------"
  echo " Last check: $(date +%H:%M:%S)"

  sleep 1
done
