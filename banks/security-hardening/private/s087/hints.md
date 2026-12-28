Inspect `/etc/audit/rules.d/apparmor.rules` first to locate the drifted setting. Update the line so it enforces `-w /etc/apparmor.d/ -p wa -k mac` without deleting the rest of the file.
