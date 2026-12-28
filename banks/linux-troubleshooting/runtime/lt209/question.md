# Fix Sysctl Forwarding Regression (edge)

Break/fix ticket for **`edge`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-edge.conf` to `net.ipv4.ip_forward=1`.
