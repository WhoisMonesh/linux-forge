# Fix Sysctl Forwarding Regression (forge)

Break/fix ticket for **`forge`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-forge.conf` to `net.ipv4.ip_forward=1`.
