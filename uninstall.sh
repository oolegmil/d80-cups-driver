#!/usr/bin/env bash
set -e

PRINTER_NAME="D80"

if [[ $EUID -ne 0 ]]; then
  echo "Run as root (sudo ./uninstall.sh)"
  exit 1
fi

echo "Removing printer queue..."
lpadmin -x "$PRINTER_NAME" 2>/dev/null || true

echo "Removing files..."
rm -f /usr/share/cups/model/d80.ppd
rm -f /usr/lib/cups/backend/d80
rm -f /usr/lib/cups/filter/d80-filter
rm -f /usr/local/bin/pbm_to_d80.py

echo "Restarting CUPS..."
systemctl restart cups

echo "🗑️  D80 driver removed."
