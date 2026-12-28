Inspect `/etc/audit/rules.d/sysctl.rules` first to locate the drifted setting. Update the line so it enforces `-w /etc/sysctl.conf -p wa -k sysctl` without deleting the rest of the file.
