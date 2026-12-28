# Fix Sysctl Forwarding Regression (grpc)

Container/VPN routing broke on `grpc` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-grpc.conf`. Update it to **`ip_forward=1`**.
