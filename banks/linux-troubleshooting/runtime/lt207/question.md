# Fix Sysctl Forwarding Regression (drift)

Break/fix ticket for **`drift`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-drift.conf` to `net.ipv4.ip_forward=1`.
