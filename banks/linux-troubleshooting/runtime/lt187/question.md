# Fix Sysctl Forwarding Regression (alpha)

Break/fix ticket for **`alpha`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-alpha.conf` to `net.ipv4.ip_forward=1`.
