# Fix Sysctl Forwarding Regression (bridge)

Break/fix ticket for **`bridge`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-bridge.conf` to `net.ipv4.ip_forward=1`.
