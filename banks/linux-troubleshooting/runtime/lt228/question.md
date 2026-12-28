# Fix Sysctl Forwarding Regression (geo)

Container/VPN routing broke on `geo` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-geo.conf`. Update it to **`ip_forward=1`**.
