```bash
grep -n 'LEGACY_DRIFT_DA146' /opt/data/dbt/models/cli.sql
sed -i 's|LEGACY_DRIFT_DA146|raw.cli_events|g' /opt/data/dbt/models/cli.sql
cat /opt/data/dbt/models/cli.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/cli.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA146`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
