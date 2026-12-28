# Fix SSH Root Login Enabled (harbor)

Break/fix ticket for **`harbor`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-harbor.conf` to `PermitRootLogin no`.
