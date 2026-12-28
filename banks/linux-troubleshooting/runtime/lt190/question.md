# Fix Sysctl Forwarding Regression (delta)

Break/fix ticket for **`delta`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-delta.conf` to `net.ipv4.ip_forward=1`.
