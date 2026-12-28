Inspect `/etc/udev/rules.d/99-cdn.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="cdn"` without deleting the rest of the file.
