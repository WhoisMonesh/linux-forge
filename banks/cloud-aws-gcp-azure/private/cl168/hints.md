**Where to look:** Start by inspecting `/opt/cloud/gcp/iam/mercury.yaml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/cloud/gcp/iam/mercury.yaml` first to locate the drifted setting. Update the line so it enforces `serviceAccount:mercury@prod-proj.iam.gserviceaccount.com` without deleting the rest of the file.
