# Fix Sysctl Forwarding Regression (epsilon)

Break/fix ticket for **`epsilon`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-epsilon.conf` to `net.ipv4.ip_forward=1`.
