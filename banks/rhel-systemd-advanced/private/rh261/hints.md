Inspect `/etc/udev/rules.d/99-boot.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="boot"` without deleting the rest of the file.
