# Fix Sysctl Forwarding Regression (img)

Container/VPN routing broke on `img` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-img.conf`. Update it to **`ip_forward=1`**.
