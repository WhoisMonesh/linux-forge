**Where to look:** Start by inspecting `/opt/data/airflow/dags/batch_dag.py` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/data/airflow/dags/batch_dag.py` first to locate the drifted setting. Update the line so it enforces `batch_pipeline` without deleting the rest of the file.
