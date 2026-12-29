**Where to look:** Start by inspecting `/opt/cloud/aws/iam/lantern.json` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/cloud/aws/iam/lantern.json` first to locate the drifted setting. Update the line so it enforces `arn:aws:s3:::lantern-bucket/*` without deleting the rest of the file.
