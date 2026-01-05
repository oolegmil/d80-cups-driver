# D80 CUPS Driver

Open-source CUPS driver for D80 thermal / A4 printers on Linux.

Status: stable  
Maintenance: active  
License: GPL-2.0-or-later

---

## Overview

Custom CUPS driver for **D80 thermal / A4 printers**, supporting both  
**USB** and **Bluetooth Classic (RFCOMM / SPP)** connections on modern Linux systems.

The project is designed to provide:
- reliable printing through CUPS
- zero binary blobs
- no vendor SDKs or closed dependencies
- production-grade systemd integration for Bluetooth
- clean separation between USB and Bluetooth paths

This driver is suitable for both desktop users and system administrators.

## 🖨️ Compatible / Rebranded Models

This driver targets the common **D80** (Letter/A4) portable thermal printer family, sold under multiple brands.

### Confirmed (vendor pages / docs)
- **LuckJingle D80** (Letter/A4 Thermal Printer) :contentReference[oaicite:2]{index=2}
- **ByteCintia D80** :contentReference[oaicite:3]{index=3}

### Reported / Unverified (community)
- **ORICO D80**

If you have a D80-labeled printer and it uses the **“Luck Jingle”** mobile app,
there is a good chance it is compatible — please open an issue with your USB IDs
and a test print result. :contentReference[oaicite:4]{index=4}

---

## 📦 Project Structure

d80-driver/
├── install.sh                  # USB install (default)
├── uninstall.sh                # USB uninstall
├── install-d80-bluetooth.sh    # Bluetooth install (optional)
├── uninstall-d80-bluetooth.sh # Bluetooth uninstall
├── README.md
├── ppd/
│   └── d80.ppd                 # Shared PPD (USB + Bluetooth)
├── filter/
│   └── d80-filter              # CUPS filter (PDF → raster → D80)
├── tools/
│   └── pbm_to_d80.py            # Raster → D80 encoder
└── systemd/
    ├── d80-bt.service          # Bluetooth systemd service
    └── d80-bt-connect.sh       # Bluetooth watchdog / connector

no hard-coded MAC addresses

no DBus dependency

no GNOME runtime dependency

The service:

waits for the printer

reconnects after reboot or suspend

survives printer power-off

guarantees /dev/rfcomm0 availability for CUPS

❗ Important Usage Notes (Bluetooth)

✅ Pair once
❌ Do not manually connect via GNOME
❌ Do not run rfcomm connect manually
✅ systemd handles everything

If printing stops:

sudo systemctl restart d80-bt.service

🖨️ Printing Quality

Text is rendered as high-contrast raster

Images use ordered dithering

Suitable for:

receipts

documents

mixed text + graphics

Planned improvements may include:

intelligent text/image separation

multiple raster profiles via PPD options

🧠 Design Philosophy

no binary blobs

no vendor SDKs

no user-side timing hacks

explicit separation: USB ≠ Bluetooth

admin-friendly

debuggable

maintainable

🧩 Troubleshooting

Check CUPS logs:

journalctl -u cups


Check Bluetooth service:

systemctl status d80-bt.service


Verify devices:

ls -l /dev/usb/lp0
ls -l /dev/rfcomm0

✅ Status

✔ USB printing: stable
✔ Bluetooth printing: stable (systemd-managed)
✔ Tested on Fedora & Ubuntu

This setup is safe for deployment on end-user systems.

🤝 Acknowledgements

The driver architecture, CUPS integration, Bluetooth systemd design,
and protocol-level tooling were developed with the assistance of
ChatGPT (OpenAI) as an interactive programming and debugging aid.

Human decisions, testing, validation, and final integration remain the
responsibility of the project maintainer.

📄 License

This project is licensed under the GNU General Public License v2 or later (GPL-2.0-or-later).

The software is provided as-is, without warranty of any kind.
You are free to modify, redistribute, and package it under the terms of the GPL.

