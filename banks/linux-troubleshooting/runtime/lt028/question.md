# Fix SSH Root Login Enabled (db)

Audit flagged **`PermitRootLogin yes`** in `/etc/ssh/sshd_config.d/fix-db.conf`. Change it to **`PermitRootLogin no`**.
