# Fix Sysctl Forwarding Regression (harbor)

Break/fix ticket for **`harbor`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-harbor.conf` to `net.ipv4.ip_forward=1`.
