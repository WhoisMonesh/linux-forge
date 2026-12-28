# Fix Sysctl Forwarding Regression (file)

Container/VPN routing broke on `file` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-file.conf`. Update it to **`ip_forward=1`**.
