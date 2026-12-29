**Where to look:** Start by inspecting `/etc/nginx/conf.d/fixtls-dashboard.conf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/nginx/conf.d/fixtls-dashboard.conf` to spot the faulty configuration, then replace it cleanly so `ssl_protocols TLSv1.2 TLSv1.3;` is active.
