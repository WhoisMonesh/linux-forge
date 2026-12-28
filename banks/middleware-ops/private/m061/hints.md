Inspect `/etc/nginx/conf.d/workers.conf` first to locate the drifted setting. Update the line so it enforces `worker_processes auto;` without deleting the rest of the file.
