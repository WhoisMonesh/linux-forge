# Fix Sysctl Forwarding Regression (comet)

Break/fix ticket for **`comet`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-comet.conf` to `net.ipv4.ip_forward=1`.
