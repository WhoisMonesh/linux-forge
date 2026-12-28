# Fix Sysctl Forwarding Regression (cert)

Container/VPN routing broke on `cert` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-cert.conf`. Update it to **`ip_forward=1`**.
