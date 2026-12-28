# Fix Sysctl Forwarding Regression (echo)

Break/fix ticket for **`echo`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-echo.conf` to `net.ipv4.ip_forward=1`.
