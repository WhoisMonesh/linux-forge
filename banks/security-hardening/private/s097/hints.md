Inspect `/etc/ssh/sshd_config.d/03-tcpfwd.conf` first to locate the drifted setting. Update the line so it enforces `AllowTcpForwarding no` without deleting the rest of the file.
