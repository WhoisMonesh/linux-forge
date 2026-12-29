**Where to look:** Start by inspecting `/opt/k8s-fix/oom-kiosk.yaml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/k8s-fix/oom-kiosk.yaml` to spot the faulty configuration, then replace it cleanly so `memory: "512Mi"` is active.
