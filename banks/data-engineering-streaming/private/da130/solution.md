```bash
grep -n 'LEGACY_DRIFT_DA130' /opt/data/dbt/models/arch.sql
sed -i 's|LEGACY_DRIFT_DA130|raw.arch_events|g' /opt/data/dbt/models/arch.sql
cat /opt/data/dbt/models/arch.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/arch.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA130`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
