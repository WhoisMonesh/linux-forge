# Fix SSH Root Login Enabled (beacon)

Break/fix ticket for **`beacon`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-beacon.conf` to `PermitRootLogin no`.
