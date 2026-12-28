# Fix Sysctl Forwarding Regression (fiber)

Break/fix ticket for **`fiber`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-fiber.conf` to `net.ipv4.ip_forward=1`.
