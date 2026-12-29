**Where to look:** Start by inspecting `/etc/exports.d/acct.exports` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/exports.d/acct.exports` first to locate the drifted setting. Update the line so it enforces `/srv/nfs/acct` without deleting the rest of the file.
