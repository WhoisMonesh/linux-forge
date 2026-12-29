**Where to look:** Start by inspecting `/opt/gitops/argocd/ember.yaml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/gitops/argocd/ember.yaml` first to locate the drifted setting. Update the line so it enforces `name: ember` without deleting the rest of the file.
