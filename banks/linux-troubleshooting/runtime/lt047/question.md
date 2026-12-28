# Fix SSH Root Login Enabled (ha)

Audit flagged **`PermitRootLogin yes`** in `/etc/ssh/sshd_config.d/fix-ha.conf`. Change it to **`PermitRootLogin no`**.
