# Fix Sysctl Forwarding Regression (lunar)

Break/fix ticket for **`lunar`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-lunar.conf` to `net.ipv4.ip_forward=1`.
