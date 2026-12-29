**Where to look:** Start by inspecting `/opt/gitops/jenkins/falcon/Jenkinsfile` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/gitops/jenkins/falcon/Jenkinsfile` first to locate the drifted setting. Update the line so it enforces `Build-falcon` without deleting the rest of the file.
