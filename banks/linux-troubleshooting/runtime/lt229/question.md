# Fix Sysctl Forwarding Regression (legacy)

Break/fix ticket for **`legacy`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-legacy.conf` to `net.ipv4.ip_forward=1`.
