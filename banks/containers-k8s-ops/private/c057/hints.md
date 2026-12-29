**Where to look:** Start by inspecting `/opt/k8s/service-payments-svc.yaml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Inspect the manifest with `cat` / `grep -n` or check pod status with `kubectl get pods -A`.

---

**Fix strategy:** Inspect `/opt/k8s/service-payments-svc.yaml` first to locate the drifted setting. Update the line so it enforces `kind: Service` without deleting the rest of the file.
