Inspect `/etc/systemd/system/watch-db.path` first to locate the drifted setting. Update the line so it enforces `PathChanged=/opt/watch/db` without deleting the rest of the file.
