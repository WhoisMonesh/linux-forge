# Fix Sysctl Forwarding Regression (beta)

Break/fix ticket for **`beta`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-beta.conf` to `net.ipv4.ip_forward=1`.
