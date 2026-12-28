Inspect `/etc/udev/rules.d/99-arch.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="arch"` without deleting the rest of the file.
