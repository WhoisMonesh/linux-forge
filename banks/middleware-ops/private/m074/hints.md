Inspect `/etc/nginx/conf.d/cache.conf` first to locate the drifted setting. Update the line so it enforces `proxy_cache_path /var/cache/nginx` without deleting the rest of the file.
