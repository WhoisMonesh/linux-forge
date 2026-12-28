# Fix Sysctl Forwarding Regression (nova)

Break/fix ticket for **`nova`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-nova.conf` to `net.ipv4.ip_forward=1`.
