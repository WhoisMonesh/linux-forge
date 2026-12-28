# Fix SSH Root Login Enabled (ci)

Audit flagged **`PermitRootLogin yes`** in `/etc/ssh/sshd_config.d/fix-ci.conf`. Change it to **`PermitRootLogin no`**.
