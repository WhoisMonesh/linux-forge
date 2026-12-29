**Where to look:** Start by inspecting `/opt/mesh/istio/vs-batch.yaml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/mesh/istio/vs-batch.yaml` first to locate the drifted setting. Update the line so it enforces `batch.svc.cluster.local` without deleting the rest of the file.
