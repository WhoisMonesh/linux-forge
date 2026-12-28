# Fix SSH Root Login Enabled (mercury)

Break/fix ticket for **`mercury`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-mercury.conf` to `PermitRootLogin no`.
