# Fix Sysctl Forwarding Regression (boot)

Container/VPN routing broke on `boot` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-boot.conf`. Update it to **`ip_forward=1`**.
