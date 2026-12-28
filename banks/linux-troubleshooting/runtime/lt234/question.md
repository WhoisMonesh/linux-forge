# Fix Sysctl Forwarding Regression (hook)

Container/VPN routing broke on `hook` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-hook.conf`. Update it to **`ip_forward=1`**.
