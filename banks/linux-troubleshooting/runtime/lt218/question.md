# Fix Sysctl Forwarding Regression (etl)

Container/VPN routing broke on `etl` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-etl.conf`. Update it to **`ip_forward=1`**.
