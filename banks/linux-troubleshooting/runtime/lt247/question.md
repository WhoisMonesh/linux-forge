# Fix Sysctl Forwarding Regression (mesh)

Container/VPN routing broke on `mesh` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-mesh.conf`. Update it to **`ip_forward=1`**.
