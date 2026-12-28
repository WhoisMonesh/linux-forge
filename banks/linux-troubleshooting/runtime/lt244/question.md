# Fix Sysctl Forwarding Regression (log)

Container/VPN routing broke on `log` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-log.conf`. Update it to **`ip_forward=1`**.
