# Fix Sysctl Forwarding Regression (orbit)

Break/fix ticket for **`orbit`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-orbit.conf` to `net.ipv4.ip_forward=1`.
