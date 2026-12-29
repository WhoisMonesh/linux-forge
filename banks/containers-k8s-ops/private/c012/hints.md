**Where to look:** Start by inspecting `/opt/dockerfiles/grafana-custom/Dockerfile` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Inspect the manifest with `cat` / `grep -n` or check pod status with `kubectl get pods -A`.

---

**Fix strategy:** Inspect `/opt/dockerfiles/grafana-custom/Dockerfile` first to locate the drifted setting. Update the line so it enforces `FROM grafana/grafana:11.2.0` without deleting the rest of the file.
