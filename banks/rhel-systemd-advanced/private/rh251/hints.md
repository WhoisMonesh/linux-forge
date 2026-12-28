Inspect `/etc/udev/rules.d/99-alert.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="alert"` without deleting the rest of the file.
