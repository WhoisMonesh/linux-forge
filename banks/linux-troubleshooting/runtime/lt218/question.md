# Fix Sysctl Forwarding Regression (granite)

Break/fix ticket for **`granite`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-granite.conf` to `net.ipv4.ip_forward=1`.
