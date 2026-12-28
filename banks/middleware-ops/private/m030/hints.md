Inspect `/etc/nginx/sites-available/email-worker.conf` first to locate the drifted setting. Update the line so it enforces `127.0.0.1:8129` without deleting the rest of the file.
