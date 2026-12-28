Inspect `/etc/audit/rules.d/sudoers.rules` first to locate the drifted setting. Update the line so it enforces `-w /etc/sudoers -p wa -k scope` without deleting the rest of the file.
