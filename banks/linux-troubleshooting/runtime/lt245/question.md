# Fix Sysctl Forwarding Regression (oxide)

Break/fix ticket for **`oxide`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-oxide.conf` to `net.ipv4.ip_forward=1`.
