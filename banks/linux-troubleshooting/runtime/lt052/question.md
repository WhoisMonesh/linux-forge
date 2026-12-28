# Fix SSH Root Login Enabled (nimbus)

Break/fix ticket for **`nimbus`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-nimbus.conf` to `PermitRootLogin no`.
