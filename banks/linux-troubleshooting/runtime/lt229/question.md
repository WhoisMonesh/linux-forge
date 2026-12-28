# Fix Sysctl Forwarding Regression (git)

Container/VPN routing broke on `git` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-git.conf`. Update it to **`ip_forward=1`**.
