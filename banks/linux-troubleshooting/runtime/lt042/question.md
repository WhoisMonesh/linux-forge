# Fix SSH Root Login Enabled (lattice)

Break/fix ticket for **`lattice`**: repair the faulty setting (`PermitRootLogin yes`) inside `/etc/ssh/sshd_config.d/fix-lattice.conf` to `PermitRootLogin no`.
