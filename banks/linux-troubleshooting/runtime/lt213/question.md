# Fix Sysctl Forwarding Regression (flare)

Break/fix ticket for **`flare`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-flare.conf` to `net.ipv4.ip_forward=1`.
