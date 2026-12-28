# Fix Sysctl Forwarding Regression (beacon)

Break/fix ticket for **`beacon`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-beacon.conf` to `net.ipv4.ip_forward=1`.
