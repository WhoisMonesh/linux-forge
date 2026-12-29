**Where to look:** Start by inspecting `/etc/ldap/ldif/key.ldif` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/ldap/ldif/key.ldif` first to locate the drifted setting. Update the line so it enforces `uid=key,ou=users` without deleting the rest of the file.
