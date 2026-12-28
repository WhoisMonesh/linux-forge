# Fix Apache Invalid Directive Syntax (dashboard)

HTTP/TLS health checks are failing for the site configured in **`/etc/apache2/sites-enabled/fixsyn-dashboard.conf`**.

**Tasks:**
1. Inspect `/etc/apache2/sites-enabled/fixsyn-dashboard.conf` (and run `nginx -t` or `apachectl configtest` where applicable) to pinpoint the faulty directive.
2. Remediate the misconfiguration so the file enforces **`ServerSignature Off`**.
3. Preserve the full virtual host/server block and verify the updated configuration.
