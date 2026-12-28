# Fix SSH Root Login Enabled (cipher)

Break/fix ticket for **`cipher`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-cipher.conf` to `PermitRootLogin no`.
