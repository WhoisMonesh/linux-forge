# Fix SSH Root Login Enabled (lens)

Break/fix ticket for **`lens`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-lens.conf` to `PermitRootLogin no`.
