# Fix Sysctl Forwarding Regression (meadow)

Break/fix ticket for **`meadow`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-meadow.conf` to `net.ipv4.ip_forward=1`.
