# Fix Sysctl Forwarding Regression (carbon)

Break/fix ticket for **`carbon`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-carbon.conf` to `net.ipv4.ip_forward=1`.
