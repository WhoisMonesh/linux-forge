Inspect `/etc/ssh/sshd_config.d/05-empty.conf` first to locate the drifted setting. Update the line so it enforces `PermitEmptyPasswords no` without deleting the rest of the file.
