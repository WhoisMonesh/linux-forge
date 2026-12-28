# Fix Sysctl Forwarding Regression (blob)

Container/VPN routing broke on `blob` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-blob.conf`. Update it to **`ip_forward=1`**.
