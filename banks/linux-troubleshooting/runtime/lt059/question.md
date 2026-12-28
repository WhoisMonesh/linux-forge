# Fix SSH Root Login Enabled (oxide)

Break/fix ticket for **`oxide`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-oxide.conf` to `PermitRootLogin no`.
