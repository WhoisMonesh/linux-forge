# Fix Sysctl Forwarding Regression (core)

Break/fix ticket for **`core`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-core.conf` to `net.ipv4.ip_forward=1`.
