# Fix Sysctl Forwarding Regression (app)

Container/VPN routing broke on `app` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-app.conf`. Update it to **`ip_forward=1`**.
