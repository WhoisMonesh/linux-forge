Inspect `/etc/audit/rules.d/nginx.rules` first to locate the drifted setting. Update the line so it enforces `-w /etc/nginx/ -p wa -k web` without deleting the rest of the file.
