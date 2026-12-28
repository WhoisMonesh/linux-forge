# Fix SSH Root Login Enabled (echo)

Break/fix ticket for **`echo`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-echo.conf` to `PermitRootLogin no`.
