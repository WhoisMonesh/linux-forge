Inspect `/etc/apparmor.d/local/cron` first to locate the drifted setting. Update the line so it enforces `/usr/local/bin/cron` without deleting the rest of the file.
