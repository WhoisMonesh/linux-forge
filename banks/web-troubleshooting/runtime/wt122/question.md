# Fix Nginx Broken Directive Syntax (admin)

HTTP/TLS health checks are failing for the site configured in **`/etc/nginx/conf.d/fixsyn-admin.conf`**.

**Tasks:**
1. Inspect `/etc/nginx/conf.d/fixsyn-admin.conf` (and run `nginx -t` or `apachectl configtest` where applicable) to pinpoint the faulty directive.
2. Remediate the misconfiguration so the file enforces **`server_tokens off;`**.
3. Preserve the full virtual host/server block and verify the updated configuration.
