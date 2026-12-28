Inspect `/etc/udev/rules.d/99-auto.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="auto"` without deleting the rest of the file.
