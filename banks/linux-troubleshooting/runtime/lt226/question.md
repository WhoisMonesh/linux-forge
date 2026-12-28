# Fix Sysctl Forwarding Regression (form)

Container/VPN routing broke on `form` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-form.conf`. Update it to **`ip_forward=1`**.
