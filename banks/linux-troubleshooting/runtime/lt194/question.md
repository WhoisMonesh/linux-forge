# Fix Sysctl Forwarding Regression (auto)

Container/VPN routing broke on `auto` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-auto.conf`. Update it to **`ip_forward=1`**.
