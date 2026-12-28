# Fix Sysctl Forwarding Regression (exp)

Container/VPN routing broke on `exp` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-exp.conf`. Update it to **`ip_forward=1`**.
