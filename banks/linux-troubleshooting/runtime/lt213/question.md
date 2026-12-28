# Fix Sysctl Forwarding Regression (data)

Container/VPN routing broke on `data` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-data.conf`. Update it to **`ip_forward=1`**.
