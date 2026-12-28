# Fix Sysctl Forwarding Regression (nimbus)

Break/fix ticket for **`nimbus`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-nimbus.conf` to `net.ipv4.ip_forward=1`.
