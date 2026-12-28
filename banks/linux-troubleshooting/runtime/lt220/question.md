# Fix Sysctl Forwarding Regression (helix)

Break/fix ticket for **`helix`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-helix.conf` to `net.ipv4.ip_forward=1`.
