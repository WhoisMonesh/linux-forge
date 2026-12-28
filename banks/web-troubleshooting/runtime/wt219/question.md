# Fix Apache SSL Disabled Flag (dashboard)

HTTP/TLS health checks are failing for the site configured in **`/etc/apache2/sites-enabled/fixssl-dashboard.conf`**.

**Tasks:**
1. Inspect `/etc/apache2/sites-enabled/fixssl-dashboard.conf` (and run `nginx -t` or `apachectl configtest` where applicable) to pinpoint the faulty directive.
2. Remediate the misconfiguration so the file enforces **`SSLEngine on`**.
3. Preserve the full virtual host/server block and verify the updated configuration.
