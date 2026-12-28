# Fix Sysctl Forwarding Regression (evt)

Container/VPN routing broke on `evt` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-evt.conf`. Update it to **`ip_forward=1`**.
