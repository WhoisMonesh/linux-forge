Inspect `/etc/audit/rules.d/selinux.rules` first to locate the drifted setting. Update the line so it enforces `-w /etc/selinux/ -p wa -k mac` without deleting the rest of the file.
