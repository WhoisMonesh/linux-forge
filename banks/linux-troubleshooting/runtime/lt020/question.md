# Fix SSH Root Login Enabled (crown)

Break/fix ticket for **`crown`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-crown.conf` to `PermitRootLogin no`.
