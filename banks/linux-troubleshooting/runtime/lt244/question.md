# Fix Sysctl Forwarding Regression (origin)

Break/fix ticket for **`origin`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-origin.conf` to `net.ipv4.ip_forward=1`.
