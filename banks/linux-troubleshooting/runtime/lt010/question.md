# Fix SSH Root Login Enabled (atlas)

Break/fix ticket for **`atlas`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-atlas.conf` to `PermitRootLogin no`.
