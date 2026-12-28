Inspect `/etc/udev/rules.d/99-core.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="core"` without deleting the rest of the file.
