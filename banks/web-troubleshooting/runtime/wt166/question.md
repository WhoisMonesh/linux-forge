# Fix Weak TLSv1.0 Protocol Outage (audit)

Security scan flagged deprecated **`TLSv1 TLSv1.1`** in `/etc/nginx/conf.d/fixtls-audit.conf`. Upgrade `ssl_protocols` to **`TLSv1.2 TLSv1.3`**.
