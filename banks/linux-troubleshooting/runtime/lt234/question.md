# Fix Sysctl Forwarding Regression (mercury)

Break/fix ticket for **`mercury`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-mercury.conf` to `net.ipv4.ip_forward=1`.
