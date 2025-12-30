#!/usr/bin/env bash
set -e

PRINTER_NAME="D80"

echo "== D80 printer driver installer =="

# Проверка за root
if [[ $EUID -ne 0 ]]; then
  echo "Run as root (sudo ./install.sh)"
  exit 1
fi

echo "[1/6] Copying PPD..."
install -m 644 ppd/d80.ppd /usr/share/cups/model/d80.ppd

echo "[2/6] Installing backend..."
install -m 755 backend/d80 /usr/lib/cups/backend/d80

echo "[3/6] Installing filter..."
install -m 755 filter/d80-filter /usr/lib/cups/filter/d80-filter

echo "[4/6] Installing helper tools..."
install -m 755 tools/pbm_to_d80.py /usr/local/bin/pbm_to_d80.py

echo "[5/6] Restarting CUPS..."
systemctl restart cups

echo "[6/6] Creating printer queue..."

# Ако вече съществува → махаме
lpadmin -x "$PRINTER_NAME" 2>/dev/null || true

lpadmin \
  -p "$PRINTER_NAME" \
  -E \
  -v d80:// \
  -P /usr/share/cups/model/d80.ppd

echo
echo "✅ Printer '$PRINTER_NAME' installed successfully."
echo "You can now print from LibreOffice, Gedit, etc."
