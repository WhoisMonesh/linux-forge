Inspect `/etc/tmpfiles.d/cron.conf` first to locate the drifted setting. Update the line so it enforces `/run/cron` without deleting the rest of the file.
