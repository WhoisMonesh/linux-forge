# Fix Sysctl Forwarding Regression (matrix)

Break/fix ticket for **`matrix`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-matrix.conf` to `net.ipv4.ip_forward=1`.
