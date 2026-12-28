# Fix Apache SSL Disabled Flag (analytics)

HTTP/TLS health checks are failing for the site configured in **`/etc/apache2/sites-enabled/fixssl-analytics.conf`**.

**Tasks:**
1. Inspect `/etc/apache2/sites-enabled/fixssl-analytics.conf` (and run `nginx -t` or `apachectl configtest` where applicable) to pinpoint the faulty directive.
2. Remediate the misconfiguration so the file enforces **`SSLEngine on`**.
3. Preserve the full virtual host/server block and verify the updated configuration.
