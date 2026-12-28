# Fix Apache SSL Disabled Flag (accounts)

HTTP/TLS health checks are failing for the site configured in **`/etc/apache2/sites-enabled/fixssl-accounts.conf`**.

**Tasks:**
1. Inspect `/etc/apache2/sites-enabled/fixssl-accounts.conf` (and run `nginx -t` or `apachectl configtest` where applicable) to pinpoint the faulty directive.
2. Remediate the misconfiguration so the file enforces **`SSLEngine on`**.
3. Preserve the full virtual host/server block and verify the updated configuration.
