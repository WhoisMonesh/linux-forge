Inspect `/etc/audit/rules.d/identity.rules` first to locate the drifted setting. Update the line so it enforces `-w /etc/passwd -p wa -k identity` without deleting the rest of the file.
