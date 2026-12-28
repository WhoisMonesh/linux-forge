# Fix Sysctl Forwarding Regression (core)

Container/VPN routing broke on `core` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-core.conf`. Update it to **`ip_forward=1`**.
