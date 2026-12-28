Inspect `/etc/ssh/sshd_config.d/04-agentfwd.conf` first to locate the drifted setting. Update the line so it enforces `AllowAgentForwarding no` without deleting the rest of the file.
