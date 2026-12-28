# Fix Sysctl Forwarding Regression (mail)

Container/VPN routing broke on `mail` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-mail.conf`. Update it to **`ip_forward=1`**.
