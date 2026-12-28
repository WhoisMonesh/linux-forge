Inspect `/etc/ssh/sshd_config.d/02-idle.conf` first to locate the drifted setting. Update the line so it enforces `ClientAliveInterval 300` without deleting the rest of the file.
