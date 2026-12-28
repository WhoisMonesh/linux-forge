# Fix Nginx Broken Directive Syntax (downloads)

HTTP/TLS health checks are failing for the site configured in **`/etc/nginx/conf.d/fixsyn-downloads.conf`**.

**Tasks:**
1. Inspect `/etc/nginx/conf.d/fixsyn-downloads.conf` (and run `nginx -t` or `apachectl configtest` where applicable) to pinpoint the faulty directive.
2. Remediate the misconfiguration so the file enforces **`server_tokens off;`**.
3. Preserve the full virtual host/server block and verify the updated configuration.
