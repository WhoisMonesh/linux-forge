# Fix Sysctl Forwarding Regression (api)

Container/VPN routing broke on `api` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-api.conf`. Update it to **`ip_forward=1`**.
