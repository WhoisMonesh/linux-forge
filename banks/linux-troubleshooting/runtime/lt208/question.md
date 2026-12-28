# Fix Sysctl Forwarding Regression (cli)

Container/VPN routing broke on `cli` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-cli.conf`. Update it to **`ip_forward=1`**.
