# Fix Sysctl Forwarding Regression (bak)

Container/VPN routing broke on `bak` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-bak.conf`. Update it to **`ip_forward=1`**.
