# Fix Sysctl Forwarding Regression (fusion)

Break/fix ticket for **`fusion`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-fusion.conf` to `net.ipv4.ip_forward=1`.
