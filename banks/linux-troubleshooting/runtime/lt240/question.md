# Fix Sysctl Forwarding Regression (inv)

Container/VPN routing broke on `inv` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-inv.conf`. Update it to **`ip_forward=1`**.
