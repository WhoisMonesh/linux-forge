# Fix Sysctl Forwarding Regression (cache)

Container/VPN routing broke on `cache` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-cache.conf`. Update it to **`ip_forward=1`**.
