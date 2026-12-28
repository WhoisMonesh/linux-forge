# Fix Sysctl Forwarding Regression (acct)

Container/VPN routing broke on `acct` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-acct.conf`. Update it to **`ip_forward=1`**.
