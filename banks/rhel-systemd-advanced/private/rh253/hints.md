Inspect `/etc/udev/rules.d/99-app.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="app"` without deleting the rest of the file.
