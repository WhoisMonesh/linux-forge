# Fix Sysctl Forwarding Regression (kite)

Break/fix ticket for **`kite`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-kite.conf` to `net.ipv4.ip_forward=1`.
