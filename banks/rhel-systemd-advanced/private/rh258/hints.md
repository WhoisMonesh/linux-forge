Inspect `/etc/udev/rules.d/99-batch.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="batch"` without deleting the rest of the file.
