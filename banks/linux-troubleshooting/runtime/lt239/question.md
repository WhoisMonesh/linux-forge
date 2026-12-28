# Fix Sysctl Forwarding Regression (node)

Break/fix ticket for **`node`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-node.conf` to `net.ipv4.ip_forward=1`.
