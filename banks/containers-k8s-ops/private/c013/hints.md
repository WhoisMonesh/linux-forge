**Where to look:** Start by inspecting `/opt/dockerfiles/redis-custom/Dockerfile` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Inspect the manifest with `cat` / `grep -n` or check pod status with `kubectl get pods -A`.

---

**Fix strategy:** Inspect `/opt/dockerfiles/redis-custom/Dockerfile` first to locate the drifted setting. Update the line so it enforces `FROM redis:7-alpine` without deleting the rest of the file.
