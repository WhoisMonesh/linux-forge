Inspect `/etc/systemd/system/app-db.slice` first to locate the drifted setting. Update the line so it enforces `Description=Slice db` without deleting the rest of the file.
