**Where to look:** Check `/etc/postgresql/16/main/conf.d/prod.conf`, `sysctl net.core.somaxconn`, and `systemctl status postgresql`.

---

**How to inspect:** Run `cat /etc/postgresql/16/main/conf.d/prod.conf` and `sysctl net.core.somaxconn`.

---

**Fix strategy:** Raise `max_connections` to `300`, `shared_buffers` to `2GB`, set `net.core.somaxconn=4096`, and start `postgresql`.
