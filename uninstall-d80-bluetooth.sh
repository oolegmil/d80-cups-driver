#!/bin/bash
set -e

echo "=== Removing D80 Bluetooth support ==="

# CUPS printer
if lpstat -p D80_BT >/dev/null 2>&1; then
  lpadmin -x D80_BT
  echo "Removed CUPS Bluetooth printer"
fi

# systemd
sudo systemctl stop d80-bt.service || true
sudo systemctl disable d80-bt.service || true
sudo rm -f /etc/systemd/system/d80-bt.service
sudo rm -f /usr/local/bin/d80-bt-connect.sh

sudo systemctl daemon-reload

# rfcomm cleanup
sudo pkill rfcomm || true
sudo rfcomm release all || true
sudo rm -f /dev/rfcomm*

echo "Bluetooth uninstall complete."
echo "USB printing is untouched."
