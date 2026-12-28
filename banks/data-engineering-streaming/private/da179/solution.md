```bash
grep -n 'LEGACY_DRIFT_DA179' /opt/data/dbt/models/job.sql
sed -i 's|LEGACY_DRIFT_DA179|raw.job_events|g' /opt/data/dbt/models/job.sql
cat /opt/data/dbt/models/job.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/job.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA179`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
