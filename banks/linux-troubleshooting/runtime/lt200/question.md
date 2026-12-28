# Fix Sysctl Forwarding Regression (bus)

Container/VPN routing broke on `bus` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-bus.conf`. Update it to **`ip_forward=1`**.
