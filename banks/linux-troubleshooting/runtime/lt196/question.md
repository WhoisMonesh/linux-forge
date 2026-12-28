# Fix Sysctl Forwarding Regression (batch)

Container/VPN routing broke on `batch` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-batch.conf`. Update it to **`ip_forward=1`**.
