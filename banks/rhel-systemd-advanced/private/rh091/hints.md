Inspect `/etc/systemd/system/watch-dns.path` first to locate the drifted setting. Update the line so it enforces `PathChanged=/opt/watch/dns` without deleting the rest of the file.
