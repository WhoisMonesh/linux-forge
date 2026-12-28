# Fix SSH Root Login Enabled (nexus)

Break/fix ticket for **`nexus`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-nexus.conf` to `PermitRootLogin no`.
