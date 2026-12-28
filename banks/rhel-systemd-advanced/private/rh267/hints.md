Inspect `/etc/udev/rules.d/99-cert.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="cert"` without deleting the rest of the file.
