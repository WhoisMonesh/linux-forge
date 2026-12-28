# Fix Sysctl Forwarding Regression (hr)

Container/VPN routing broke on `hr` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-hr.conf`. Update it to **`ip_forward=1`**.
