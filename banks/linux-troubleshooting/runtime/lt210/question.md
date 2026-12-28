# Fix Sysctl Forwarding Regression (ember)

Break/fix ticket for **`ember`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-ember.conf` to `net.ipv4.ip_forward=1`.
