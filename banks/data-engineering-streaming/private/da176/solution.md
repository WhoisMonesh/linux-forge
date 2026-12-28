```bash
grep -n 'LEGACY_DRIFT_DA176' /opt/data/dbt/models/img.sql
sed -i 's|LEGACY_DRIFT_DA176|raw.img_events|g' /opt/data/dbt/models/img.sql
cat /opt/data/dbt/models/img.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/img.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA176`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
