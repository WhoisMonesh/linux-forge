# Fix Sysctl Forwarding Regression (cron)

Container/VPN routing broke on `cron` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-cron.conf`. Update it to **`ip_forward=1`**.
