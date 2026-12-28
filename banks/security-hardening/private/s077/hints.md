Inspect `/etc/audit/rules.d/shadow.rules` first to locate the drifted setting. Update the line so it enforces `-w /etc/shadow -p wa -k shadow` without deleting the rest of the file.
