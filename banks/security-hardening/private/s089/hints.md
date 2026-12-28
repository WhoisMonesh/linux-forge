Inspect `/etc/audit/rules.d/systemd.rules` first to locate the drifted setting. Update the line so it enforces `-w /etc/systemd/system/ -p wa -k units` without deleting the rest of the file.
