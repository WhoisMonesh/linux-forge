# Fix Sysctl Forwarding Regression (fw)

Container/VPN routing broke on `fw` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-fw.conf`. Update it to **`ip_forward=1`**.
