# Fix Sysctl Forwarding Regression (flag)

Container/VPN routing broke on `flag` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-flag.conf`. Update it to **`ip_forward=1`**.
