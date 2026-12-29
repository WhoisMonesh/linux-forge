**Where to look:** Start by inspecting `/opt/fix-perm/alert.env` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/fix-perm/alert.env` to spot the faulty configuration, then replace it cleanly so `SECRET_SAFE=1` is active.
