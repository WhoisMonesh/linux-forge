**Where to look:** Start by inspecting `/etc/mysql/mysql.conf.d/checkout.cnf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Inspect the drop-in config with `grep -n` and check parameter names/units before saving.

---

**Fix strategy:** Inspect `/etc/mysql/mysql.conf.d/checkout.cnf` first to locate the drifted setting. Update the line so it enforces `# checkout` without deleting the rest of the file.
