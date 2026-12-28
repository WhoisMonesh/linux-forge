# Fix SSH Root Login Enabled (matrix)

Break/fix ticket for **`matrix`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-matrix.conf` to `PermitRootLogin no`.
