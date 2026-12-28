# Fix Tomcat Insufficient 64m Heap OOM (dashboard)

HTTP/TLS health checks are failing for the site configured in **`/opt/tomcat-fix-dashboard/bin/setenv.sh`**.

**Tasks:**
1. Inspect `/opt/tomcat-fix-dashboard/bin/setenv.sh` (and run `nginx -t` or `apachectl configtest` where applicable) to pinpoint the faulty directive.
2. Remediate the misconfiguration so the file enforces **`-Xmx1024m`**.
3. Preserve the full virtual host/server block and verify the updated configuration.
