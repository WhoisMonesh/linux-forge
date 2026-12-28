# Fix Sysctl Forwarding Regression (meteor)

Break/fix ticket for **`meteor`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-meteor.conf` to `net.ipv4.ip_forward=1`.
