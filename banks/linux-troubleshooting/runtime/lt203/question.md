# Fix Sysctl Forwarding Regression (cobalt)

Break/fix ticket for **`cobalt`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-cobalt.conf` to `net.ipv4.ip_forward=1`.
