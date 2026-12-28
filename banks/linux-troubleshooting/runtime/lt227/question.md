# Fix Sysctl Forwarding Regression (lantern)

Break/fix ticket for **`lantern`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-lantern.conf` to `net.ipv4.ip_forward=1`.
