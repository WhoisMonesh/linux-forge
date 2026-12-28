```bash
grep -n 'LEGACY_DRIFT_DA143' /opt/data/dbt/models/cert.sql
sed -i 's|LEGACY_DRIFT_DA143|raw.cert_events|g' /opt/data/dbt/models/cert.sql
cat /opt/data/dbt/models/cert.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/cert.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA143`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
