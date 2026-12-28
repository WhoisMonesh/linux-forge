# Fix Sysctl Forwarding Regression (bill)

Container/VPN routing broke on `bill` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-bill.conf`. Update it to **`ip_forward=1`**.
