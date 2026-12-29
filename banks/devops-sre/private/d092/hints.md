**Where to look:** Start by inspecting `/etc/ssl/private/grafana.key` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Run `openssl req -x509 -nodes -keyout /etc/ssl/private/grafana.key -out /etc/ssl/certs/grafana.crt`.
