# Fix Sysctl Forwarding Regression (glide)

Break/fix ticket for **`glide`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-glide.conf` to `net.ipv4.ip_forward=1`.
