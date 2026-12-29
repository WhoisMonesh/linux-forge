**Where to look:** Inspect `/etc/logrotate.d/webapp` and `/etc/fstab`.

---

**How to inspect:** Run `cat /etc/logrotate.d/webapp` and `grep /srv/data /etc/fstab`.

---

**Fix strategy:** Replace `rotate 999` → `rotate 14`, `nocompress` → `compress`, and `ro,noexec` → `defaults,noatime`.
