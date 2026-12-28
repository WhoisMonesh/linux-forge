# Fix Sysctl Forwarding Regression (edge)

Container/VPN routing broke on `edge` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-edge.conf`. Update it to **`ip_forward=1`**.
