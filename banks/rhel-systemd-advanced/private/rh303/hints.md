Inspect `/etc/udev/rules.d/99-job.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="job"` without deleting the rest of the file.
