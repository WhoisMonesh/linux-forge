# Fix SSH Root Login Enabled (drift)

Break/fix ticket for **`drift`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-drift.conf` to `PermitRootLogin no`.
