Inspect `/etc/udev/rules.d/99-key.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="key"` without deleting the rest of the file.
