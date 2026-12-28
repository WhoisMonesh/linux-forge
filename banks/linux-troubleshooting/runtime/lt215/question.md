# Fix Sysctl Forwarding Regression (frost)

Break/fix ticket for **`frost`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-frost.conf` to `net.ipv4.ip_forward=1`.
