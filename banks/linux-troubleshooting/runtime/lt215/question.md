# Fix Sysctl Forwarding Regression (dns)

Container/VPN routing broke on `dns` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-dns.conf`. Update it to **`ip_forward=1`**.
