# Fix Weak TLSv1.0 Protocol Outage (analytics)

HTTP/TLS health checks are failing for the site configured in **`/etc/nginx/conf.d/fixtls-analytics.conf`**.

**Tasks:**
1. Inspect `/etc/nginx/conf.d/fixtls-analytics.conf` (and run `nginx -t` or `apachectl configtest` where applicable) to pinpoint the faulty directive.
2. Remediate the misconfiguration so the file enforces **`ssl_protocols TLSv1.2 TLSv1.3;`**.
3. Preserve the full virtual host/server block and verify the updated configuration.
