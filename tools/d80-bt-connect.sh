#!/bin/bash
set -e

SPP_UUID="00001101-0000-1000-8000-00805f9b34fb"
BT_DIR="/var/lib/bluetooth"

find_printer_mac() {
  for ctrl in /var/lib/bluetooth/*; do
    [ -d "$ctrl" ] || continue

    for dev in "$ctrl"/*; do
      [ -f "$dev/info" ] || continue

      # must be trusted
      grep -q 'Trusted=true' "$dev/info" || continue

      # must support Serial Port Profile (SPP)
      grep -q '00001101-0000-1000-8000-00805f9b34fb' "$dev/info" || continue

      basename "$dev"
      return 0
    done
  done

  return 1
}


MAC=$(find_printer_mac)

if [ -z "$MAC" ]; then
  echo "D80 Bluetooth printer not found in BlueZ cache" >&2
  exit 1
fi

echo "Using Bluetooth printer $MAC"

while true; do
  if [ -c /dev/rfcomm0 ]; then
    sleep 5
    continue
  fi

  rfcomm release all || true
  rm -f /dev/rfcomm0

  rfcomm connect rfcomm0 "$MAC" || true
  sleep 2
done
