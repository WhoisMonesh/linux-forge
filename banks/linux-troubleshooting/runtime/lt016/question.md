# Fix SSH Root Login Enabled (cloud)

Break/fix ticket for **`cloud`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-cloud.conf` to `PermitRootLogin no`.
