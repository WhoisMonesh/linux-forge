Inspect `/etc/udev/rules.d/99-data.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="data"` without deleting the rest of the file.
