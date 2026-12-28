```bash
grep -n 'LEGACY_DRIFT_DA137' /opt/data/dbt/models/boot.sql
sed -i 's|LEGACY_DRIFT_DA137|raw.boot_events|g' /opt/data/dbt/models/boot.sql
cat /opt/data/dbt/models/boot.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/boot.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA137`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
