Inspect `/etc/audit/rules.d/sshd.rules` first to locate the drifted setting. Update the line so it enforces `-w /etc/ssh/sshd_config -p wa -k sshd` without deleting the rest of the file.
