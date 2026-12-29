**Where to look:** Start by inspecting `/opt/cloud/aws/s3/mercury-lifecycle.json` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/cloud/aws/s3/mercury-lifecycle.json` first to locate the drifted setting. Update the line so it enforces `expire-mercury` without deleting the rest of the file.
