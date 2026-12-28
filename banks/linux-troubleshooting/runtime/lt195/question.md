# Fix Sysctl Forwarding Regression (apex)

Break/fix ticket for **`apex`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-apex.conf` to `net.ipv4.ip_forward=1`.
