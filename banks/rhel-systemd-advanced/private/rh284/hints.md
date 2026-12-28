Inspect `/etc/udev/rules.d/99-file.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="file"` without deleting the rest of the file.
