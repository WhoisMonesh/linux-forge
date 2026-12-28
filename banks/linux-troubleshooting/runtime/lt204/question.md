# Fix Sysctl Forwarding Regression (cdn)

Container/VPN routing broke on `cdn` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-cdn.conf`. Update it to **`ip_forward=1`**.
