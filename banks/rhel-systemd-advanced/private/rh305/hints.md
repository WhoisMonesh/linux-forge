Inspect `/etc/udev/rules.d/99-kiosk.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="kiosk"` without deleting the rest of the file.
