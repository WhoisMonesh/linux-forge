**Where to look:** Start by inspecting `/etc/apache2/sites-enabled/fixssl-analytics.conf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/apache2/sites-enabled/fixssl-analytics.conf` to spot the faulty configuration, then replace it cleanly so `SSLEngine on` is active.
