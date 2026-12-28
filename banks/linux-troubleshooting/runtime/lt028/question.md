# Fix SSH Root Login Enabled (forge)

Break/fix ticket for **`forge`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-forge.conf` to `PermitRootLogin no`.
