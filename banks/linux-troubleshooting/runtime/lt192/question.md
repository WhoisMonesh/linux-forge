# Fix Sysctl Forwarding Regression (zeta)

Break/fix ticket for **`zeta`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-zeta.conf` to `net.ipv4.ip_forward=1`.
