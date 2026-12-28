# Fix Sysctl Forwarding Regression (atlas)

Break/fix ticket for **`atlas`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-atlas.conf` to `net.ipv4.ip_forward=1`.
