# Fix Weak TLSv1.0 Protocol Outage (forum)

Security scan flagged deprecated **`TLSv1 TLSv1.1`** in `/etc/nginx/conf.d/fixtls-forum.conf`. Upgrade `ssl_protocols` to **`TLSv1.2 TLSv1.3`**.
