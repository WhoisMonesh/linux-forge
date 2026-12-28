# Fix Sysctl Forwarding Regression (nexus)

Break/fix ticket for **`nexus`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-nexus.conf` to `net.ipv4.ip_forward=1`.
