# Fix Tomcat Invalid Connector Port (analytics)

HTTP/TLS health checks are failing for the site configured in **`/opt/tomcat-fix-analytics/conf/server.xml`**.

**Tasks:**
1. Inspect `/opt/tomcat-fix-analytics/conf/server.xml` (and run `nginx -t` or `apachectl configtest` where applicable) to pinpoint the faulty directive.
2. Remediate the misconfiguration so the file enforces **`Connector port="8080"`**.
3. Preserve the full virtual host/server block and verify the updated configuration.
