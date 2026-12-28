# Fix Sysctl Forwarding Regression (fin)

Container/VPN routing broke on `fin` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-fin.conf`. Update it to **`ip_forward=1`**.
