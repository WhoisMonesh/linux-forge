Inspect `/etc/udev/rules.d/99-ci.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="ci"` without deleting the rest of the file.
