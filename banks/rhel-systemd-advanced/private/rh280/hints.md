Inspect `/etc/udev/rules.d/99-etl.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="etl"` without deleting the rest of the file.
