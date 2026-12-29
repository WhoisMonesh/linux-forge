**Where to look:** Start by inspecting `/opt/compose/gitlab-runner/docker-compose.yml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Inspect the manifest with `cat` / `grep -n` or check pod status with `kubectl get pods -A`.

---

**Fix strategy:** Inspect `/opt/compose/gitlab-runner/docker-compose.yml` first to locate the drifted setting. Update the line so it enforces `gitlab-runner:` without deleting the rest of the file.
