# Fix Sysctl Forwarding Regression (gw)

Container/VPN routing broke on `gw` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-gw.conf`. Update it to **`ip_forward=1`**.
