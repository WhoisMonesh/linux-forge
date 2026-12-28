Inspect `/etc/udev/rules.d/99-bus.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="bus"` without deleting the rest of the file.
