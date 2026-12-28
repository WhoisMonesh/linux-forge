# Fix Sysctl Forwarding Regression (crown)

Break/fix ticket for **`crown`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-crown.conf` to `net.ipv4.ip_forward=1`.
