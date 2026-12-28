# Fix Sysctl Forwarding Regression (theta)

Break/fix ticket for **`theta`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-theta.conf` to `net.ipv4.ip_forward=1`.
