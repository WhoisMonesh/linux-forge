Inspect `/etc/audit/rules.d/group.rules` first to locate the drifted setting. Update the line so it enforces `-w /etc/group -p wa -k group` without deleting the rest of the file.
