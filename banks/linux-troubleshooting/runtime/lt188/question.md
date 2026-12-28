# Fix Sysctl Forwarding Regression (adm)

Container/VPN routing broke on `adm` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-adm.conf`. Update it to **`ip_forward=1`**.
