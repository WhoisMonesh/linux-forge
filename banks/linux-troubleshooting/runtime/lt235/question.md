# Fix Sysctl Forwarding Regression (mesh)

Break/fix ticket for **`mesh`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-mesh.conf` to `net.ipv4.ip_forward=1`.
