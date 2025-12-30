#!/bin/bash
set -e

echo "=== Installing D80 Bluetooth support ==="

# systemd
sudo install -m 755 ./tools/d80-bt-connect.sh /usr/local/bin/
sudo install -m 644 ./tools/d80-bt.service /etc/systemd/system/

sudo systemctl daemon-reload
sudo systemctl enable d80-bt.service
sudo systemctl restart bluetooth
sudo systemctl start d80-bt.service

# CUPS printer (Bluetooth)
if lpstat -p D80_BT >/dev/null 2>&1; then
  echo "CUPS Bluetooth printer already exists"
else
  lpadmin -p D80_BT \
    -E \
    -v serial:/dev/rfcomm0 \
    -P /usr/share/cups/model/d80.ppd
fi

echo "Bluetooth install complete."
echo "NOTE: Use GNOME Bluetooth ONLY for pairing, not for Connect."
