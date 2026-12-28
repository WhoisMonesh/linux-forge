Inspect `/etc/audit/rules.d/hosts.rules` first to locate the drifted setting. Update the line so it enforces `-w /etc/hosts -p wa -k network` without deleting the rest of the file.
