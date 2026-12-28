# Fix Sysctl Forwarding Regression (docs)

Container/VPN routing broke on `docs` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-docs.conf`. Update it to **`ip_forward=1`**.
