# Fix Sysctl Forwarding Regression (kiosk)

Container/VPN routing broke on `kiosk` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-kiosk.conf`. Update it to **`ip_forward=1`**.
