# Fix Sysctl Forwarding Regression (key)

Container/VPN routing broke on `key` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-key.conf`. Update it to **`ip_forward=1`**.
