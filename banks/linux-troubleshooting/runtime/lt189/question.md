# Fix Sysctl Forwarding Regression (alert)

Container/VPN routing broke on `alert` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-alert.conf`. Update it to **`ip_forward=1`**.
