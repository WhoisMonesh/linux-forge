Inspect `/etc/samba/conf.d/auth.conf` first to locate the drifted setting. Update the line so it enforces `path = /srv/smb/auth` without deleting the rest of the file.
