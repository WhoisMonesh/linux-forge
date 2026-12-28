# Fix Weak TLSv1.0 Protocol Outage (billing)

Security scan flagged deprecated **`TLSv1 TLSv1.1`** in `/etc/nginx/conf.d/fixtls-billing.conf`. Upgrade `ssl_protocols` to **`TLSv1.2 TLSv1.3`**.
