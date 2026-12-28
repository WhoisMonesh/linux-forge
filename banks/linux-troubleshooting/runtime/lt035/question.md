# Fix SSH Root Login Enabled (horizon)

Break/fix ticket for **`horizon`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-horizon.conf` to `PermitRootLogin no`.
