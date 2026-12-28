# Fix SSH Root Login Enabled (cedar)

Break/fix ticket for **`cedar`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-cedar.conf` to `PermitRootLogin no`.
