# Fix Weak TLSv1.0 Protocol Outage (finance)

Security scan flagged deprecated **`TLSv1 TLSv1.1`** in `/etc/nginx/conf.d/fixtls-finance.conf`. Upgrade `ssl_protocols` to **`TLSv1.2 TLSv1.3`**.
