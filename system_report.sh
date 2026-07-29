#!/usr/bin/env bash

set -euo pipefail

echo "====================================="
echo "        BASIC SYSTEM REPORT          "
echo "====================================="


echo "Date: $(date)"
echo "User: $(whoami)"
echo "Host Name: $(hostname)"


echo
echo "Operating System"
if [[ -f /etc/os-release ]];  then
   grep '^PRETTY_NAME=' /etc/os-release | cut -d= -f2 | tr -d '"'
else
  echo "could not be identificate"
fi


echo
echo "Kernel"
uname -r


echo
echo "Time on"
uptime -p

echo
echo "Available Processors"
nproc

echo
echo "RAM"
free -h

echo
echo "Disk space"
df -h /

echo
echo "IP Address"
hostname -I 2>/dev/null || echo "No available"

echo
echo "Internet Connection"
if ping -c 1 -W 2 8.8.8.8 > /dev/null 2>&1; then
    echo "Connection available."
else
    echo "No connection or ping is blocked."
fi

echo
echo "====================================="
echo "          REPORT COMPLETE            "
echo "====================================="
