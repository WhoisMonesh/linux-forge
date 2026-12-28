# Fix Sysctl Forwarding Regression (onyx)

Break/fix ticket for **`onyx`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-onyx.conf` to `net.ipv4.ip_forward=1`.
