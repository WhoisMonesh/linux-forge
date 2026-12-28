# Fix Sysctl Forwarding Regression (idx)

Container/VPN routing broke on `idx` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-idx.conf`. Update it to **`ip_forward=1`**.
