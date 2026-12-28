Inspect `/etc/ldap/ldif/auth.ldif` first to locate the drifted setting. Update the line so it enforces `uid=auth,ou=users` without deleting the rest of the file.
