# Fix Sysctl Forwarding Regression (calc)

Container/VPN routing broke on `calc` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-calc.conf`. Update it to **`ip_forward=1`**.
