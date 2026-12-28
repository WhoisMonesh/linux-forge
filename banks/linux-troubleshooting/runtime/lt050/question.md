# Fix SSH Root Login Enabled (meteor)

Break/fix ticket for **`meteor`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-meteor.conf` to `PermitRootLogin no`.
