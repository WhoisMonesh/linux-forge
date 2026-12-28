Inspect `/etc/udev/rules.d/99-cron.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="cron"` without deleting the rest of the file.
