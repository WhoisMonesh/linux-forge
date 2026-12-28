# Fix Sysctl Forwarding Regression (auth)

Container/VPN routing broke on `auth` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-auth.conf`. Update it to **`ip_forward=1`**.
