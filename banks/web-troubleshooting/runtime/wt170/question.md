# Fix Weak TLSv1.0 Protocol Outage (booking)

Security scan flagged deprecated **`TLSv1 TLSv1.1`** in `/etc/nginx/conf.d/fixtls-booking.conf`. Upgrade `ssl_protocols` to **`TLSv1.2 TLSv1.3`**.
