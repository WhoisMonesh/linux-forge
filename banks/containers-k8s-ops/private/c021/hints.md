**Where to look:** Start by inspecting `/opt/dockerfiles/busybox-init/Dockerfile` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Inspect the manifest with `cat` / `grep -n` or check pod status with `kubectl get pods -A`.

---

**Fix strategy:** Inspect `/opt/dockerfiles/busybox-init/Dockerfile` first to locate the drifted setting. Update the line so it enforces `FROM busybox:1.37` without deleting the rest of the file.
