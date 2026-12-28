# Fix SSH Root Login Enabled (carbon)

Break/fix ticket for **`carbon`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-carbon.conf` to `PermitRootLogin no`.
