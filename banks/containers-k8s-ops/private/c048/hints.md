**Where to look:** Start by inspecting `/opt/compose/wordpress-mariadb/docker-compose.yml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Inspect the manifest with `cat` / `grep -n` or check pod status with `kubectl get pods -A`.

---

**Fix strategy:** Inspect `/opt/compose/wordpress-mariadb/docker-compose.yml` first to locate the drifted setting. Update the line so it enforces `wordpress-mariadb:` without deleting the rest of the file.
