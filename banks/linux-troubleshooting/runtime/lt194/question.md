# Fix Sysctl Forwarding Regression (omega)

Break/fix ticket for **`omega`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-omega.conf` to `net.ipv4.ip_forward=1`.
