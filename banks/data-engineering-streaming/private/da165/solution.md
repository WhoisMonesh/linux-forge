```bash
grep -n 'LEGACY_DRIFT_DA165' /opt/data/dbt/models/fw.sql
sed -i 's|LEGACY_DRIFT_DA165|raw.fw_events|g' /opt/data/dbt/models/fw.sql
cat /opt/data/dbt/models/fw.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/fw.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA165`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
