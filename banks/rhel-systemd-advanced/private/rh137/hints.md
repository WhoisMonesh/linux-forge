Inspect `/etc/systemd/system/app-boot.slice` first to locate the drifted setting. Update the line so it enforces `Description=Slice boot` without deleting the rest of the file.
