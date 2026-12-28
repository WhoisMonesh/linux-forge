# Fix Sysctl Forwarding Regression (phoenix)

Break/fix ticket for **`phoenix`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-phoenix.conf` to `net.ipv4.ip_forward=1`.
