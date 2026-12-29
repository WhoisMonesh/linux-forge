**Where to look:** Start by inspecting `/opt/acl/budget.csv` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Run `setfacl -m u:fin-acl:r /opt/acl/budget.csv`.
