# Fix Sysctl Forwarding Regression (lattice)

Break/fix ticket for **`lattice`**: repair the faulty setting (`ip_forward=0`) inside `/etc/sysctl.d/fix-lattice.conf` to `net.ipv4.ip_forward=1`.
