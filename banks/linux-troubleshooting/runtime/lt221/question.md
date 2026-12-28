# Fix Sysctl Forwarding Regression (fed)

Container/VPN routing broke on `fed` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-fed.conf`. Update it to **`ip_forward=1`**.
