**Where to look:** Start by inspecting `/opt/helm/minio-chart/Chart.yaml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Inspect the manifest with `cat` / `grep -n` or check pod status with `kubectl get pods -A`.

---

**Fix strategy:** Inspect `/opt/helm/minio-chart/Chart.yaml` first to locate the drifted setting. Update the line so it enforces `name: minio-chart` without deleting the rest of the file.
