# Fix Nginx 502 Bad Gateway Upstream (dashboard)

HTTP/TLS health checks are failing for the site configured in **`/etc/nginx/sites-enabled/fix502-dashboard.conf`**.

**Tasks:**
1. Inspect `/etc/nginx/sites-enabled/fix502-dashboard.conf` (and run `nginx -t` or `apachectl configtest` where applicable) to pinpoint the faulty directive.
2. Remediate the misconfiguration so the file enforces **`proxy_pass http://127.0.0.1:8080;`**.
3. Preserve the full virtual host/server block and verify the updated configuration.
