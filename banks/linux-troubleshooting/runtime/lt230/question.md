# Fix Sysctl Forwarding Regression (lens)

Break/fix ticket for **`lens`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-lens.conf` to `net.ipv4.ip_forward=1`.
