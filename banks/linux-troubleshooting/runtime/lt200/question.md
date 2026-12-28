# Fix Sysctl Forwarding Regression (cedar)

Break/fix ticket for **`cedar`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-cedar.conf` to `net.ipv4.ip_forward=1`.
