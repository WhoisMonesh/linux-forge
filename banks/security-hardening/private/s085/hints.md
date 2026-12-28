Inspect `/etc/audit/rules.d/pam.rules` first to locate the drifted setting. Update the line so it enforces `-w /etc/pam.d/ -p wa -k pam` without deleting the rest of the file.
