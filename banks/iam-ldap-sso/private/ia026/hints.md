Inspect `/etc/ldap/ldif/cron.ldif` first to locate the drifted setting. Update the line so it enforces `uid=cron,ou=users` without deleting the rest of the file.
