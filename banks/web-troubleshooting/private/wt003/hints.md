**Where to look:** Start by inspecting `/etc/nginx/sites-enabled/fix502-analytics.conf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/nginx/sites-enabled/fix502-analytics.conf` to spot the faulty configuration, then replace it cleanly so `proxy_pass http://127.0.0.1:8080;` is active.
