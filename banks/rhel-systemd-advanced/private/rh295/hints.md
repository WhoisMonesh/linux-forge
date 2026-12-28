Inspect `/etc/udev/rules.d/99-ha.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="ha"` without deleting the rest of the file.
