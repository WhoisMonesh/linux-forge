Inspect `/etc/udev/rules.d/99-fed.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="fed"` without deleting the rest of the file.
