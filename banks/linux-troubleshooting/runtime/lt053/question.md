# Fix SSH Root Login Enabled (node)

Break/fix ticket for **`node`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-node.conf` to `PermitRootLogin no`.
