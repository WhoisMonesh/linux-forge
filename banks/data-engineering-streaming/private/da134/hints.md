**Where to look:** Start by inspecting `/opt/data/dbt/models/batch.sql` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/data/dbt/models/batch.sql` first to locate the drifted setting. Update the line so it enforces `raw.batch_events` without deleting the rest of the file.
