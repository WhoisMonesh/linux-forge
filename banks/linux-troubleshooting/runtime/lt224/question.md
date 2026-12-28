# Fix Sysctl Forwarding Regression (jet)

Break/fix ticket for **`jet`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-jet.conf` to `net.ipv4.ip_forward=1`.
