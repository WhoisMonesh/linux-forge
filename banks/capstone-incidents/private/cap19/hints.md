**Where to look:** Check `/etc/systemd/system/edge-api.service`, `/etc/nginx/conf.d/limits.conf`, and `sysctl fs.file-max`.

---

**How to inspect:** Run `grep LimitNOFILE /etc/systemd/system/edge-api.service` and `cat /etc/nginx/conf.d/limits.conf`.

---

**Fix strategy:** Raise `LimitNOFILE` to `65536`, `worker_connections` to `4096`, and `fs.file-max=2097152`.
