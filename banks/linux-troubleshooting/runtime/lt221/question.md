# Fix Sysctl Forwarding Regression (horizon)

Break/fix ticket for **`horizon`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-horizon.conf` to `net.ipv4.ip_forward=1`.
