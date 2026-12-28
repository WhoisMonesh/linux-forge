# Fix Sysctl Forwarding Regression (arch)

Container/VPN routing broke on `arch` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-arch.conf`. Update it to **`ip_forward=1`**.
