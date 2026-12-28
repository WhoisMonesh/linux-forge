# Fix Sysctl Forwarding Regression (iron)

Break/fix ticket for **`iron`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-iron.conf` to `net.ipv4.ip_forward=1`.
