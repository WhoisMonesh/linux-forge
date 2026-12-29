**Where to look:** Start by inspecting `/etc/cron.d/fix-cache` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/cron.d/fix-cache` to spot the faulty configuration, then replace it cleanly so `0 * * * *` is active.
