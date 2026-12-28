# Fix Sysctl Forwarding Regression (map)

Container/VPN routing broke on `map` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-map.conf`. Update it to **`ip_forward=1`**.
