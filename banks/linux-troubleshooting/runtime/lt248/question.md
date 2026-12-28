# Fix Sysctl Forwarding Regression (meta)

Container/VPN routing broke on `meta` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-meta.conf`. Update it to **`ip_forward=1`**.
