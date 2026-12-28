# Fix Sysctl Forwarding Regression (flow)

Container/VPN routing broke on `flow` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-flow.conf`. Update it to **`ip_forward=1`**.
