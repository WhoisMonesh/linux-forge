# Fix SSH Root Login Enabled (nova)

Break/fix ticket for **`nova`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-nova.conf` to `PermitRootLogin no`.
