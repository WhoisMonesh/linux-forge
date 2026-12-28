# Fix Sysctl Forwarding Regression (kernel)

Break/fix ticket for **`kernel`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-kernel.conf` to `net.ipv4.ip_forward=1`.
