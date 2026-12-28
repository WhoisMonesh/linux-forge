Inspect `/etc/udev/rules.d/99-cache.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="cache"` without deleting the rest of the file.
