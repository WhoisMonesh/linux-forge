```bash
grep -n 'LEGACY_DRIFT_DA178' /opt/data/dbt/models/inv.sql
sed -i 's|LEGACY_DRIFT_DA178|raw.inv_events|g' /opt/data/dbt/models/inv.sql
cat /opt/data/dbt/models/inv.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/inv.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA178`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
