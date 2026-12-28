Inspect `/etc/udev/rules.d/99-api.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="api"` without deleting the rest of the file.
