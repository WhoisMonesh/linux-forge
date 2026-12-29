**Where to look:** Start by inspecting `/etc/keycloak/clients/alert.json` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/keycloak/clients/alert.json` first to locate the drifted setting. Update the line so it enforces `alert-app` without deleting the rest of the file.
