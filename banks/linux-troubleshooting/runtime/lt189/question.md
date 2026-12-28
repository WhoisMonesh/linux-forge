# Fix Sysctl Forwarding Regression (gamma)

Break/fix ticket for **`gamma`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-gamma.conf` to `net.ipv4.ip_forward=1`.
