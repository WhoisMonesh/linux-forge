Inspect `/etc/fail2ban/jail.d/sshd.local` first to locate the drifted setting. Update the line so it enforces `maxretry = 3` without deleting the rest of the file.
