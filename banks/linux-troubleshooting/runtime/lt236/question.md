# Fix Sysctl Forwarding Regression (iam)

Container/VPN routing broke on `iam` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-iam.conf`. Update it to **`ip_forward=1`**.
