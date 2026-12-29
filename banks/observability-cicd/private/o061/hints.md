**Where to look:** Start by inspecting `/opt/cicd/.github/workflows/nightly-e2e.yml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/cicd/.github/workflows/nightly-e2e.yml` first to locate the drifted setting. Update the line so it enforces `name: nightly-e2e` without deleting the rest of the file.
