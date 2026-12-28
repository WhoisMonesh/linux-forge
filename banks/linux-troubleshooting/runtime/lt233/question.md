# Fix Sysctl Forwarding Regression (ha)

Container/VPN routing broke on `ha` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-ha.conf`. Update it to **`ip_forward=1`**.
