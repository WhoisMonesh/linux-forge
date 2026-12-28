```bash
grep -n 'LEGACY_DRIFT_DA241' /opt/data/clickhouse/job.sql
sed -i 's|LEGACY_DRIFT_DA241|job_logs|g' /opt/data/clickhouse/job.sql
cat /opt/data/clickhouse/job.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/job.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA241`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
