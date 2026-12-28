# Fix SSH Root Login Enabled (cobalt)

Break/fix ticket for **`cobalt`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-cobalt.conf` to `PermitRootLogin no`.
