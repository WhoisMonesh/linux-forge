Inspect `/etc/audit/rules.d/sudoers-d.rules` first to locate the drifted setting. Update the line so it enforces `-w /etc/sudoers.d/ -p wa -k scope` without deleting the rest of the file.
