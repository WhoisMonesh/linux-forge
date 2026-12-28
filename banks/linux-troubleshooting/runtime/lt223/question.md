# Fix Sysctl Forwarding Regression (jade)

Break/fix ticket for **`jade`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-jade.conf` to `net.ipv4.ip_forward=1`.
