# Fix SSH Root Login Enabled (pilot)

Break/fix ticket for **`pilot`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-pilot.conf` to `PermitRootLogin no`.
