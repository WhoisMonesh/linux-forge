Inspect `/etc/udev/rules.d/99-meta.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="meta"` without deleting the rest of the file.
