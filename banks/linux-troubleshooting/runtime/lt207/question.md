# Fix Sysctl Forwarding Regression (ci)

Container/VPN routing broke on `ci` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-ci.conf`. Update it to **`ip_forward=1`**.
