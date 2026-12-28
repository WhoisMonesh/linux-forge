Inspect `/etc/fail2ban/jail.d/recidive.local` first to locate the drifted setting. Update the line so it enforces `bantime = 86400` without deleting the rest of the file.
