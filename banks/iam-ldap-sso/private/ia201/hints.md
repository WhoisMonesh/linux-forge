**Where to look:** Start by inspecting `/etc/keycloak/clients/cache.json` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/keycloak/clients/cache.json` first to locate the drifted setting. Update the line so it enforces `cache-app` without deleting the rest of the file.
