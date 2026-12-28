# Fix Sysctl Forwarding Regression (peak)

Break/fix ticket for **`peak`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-peak.conf` to `net.ipv4.ip_forward=1`.
