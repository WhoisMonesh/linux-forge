Inspect `/etc/udev/rules.d/99-evt.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="evt"` without deleting the rest of the file.
