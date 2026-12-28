Inspect `/etc/cron.d/ldap-sync` first to locate the drifted setting. Update the line so it enforces `15 2 * * * root /usr/local/bin/ldap-sync.sh` without deleting the rest of the file.
