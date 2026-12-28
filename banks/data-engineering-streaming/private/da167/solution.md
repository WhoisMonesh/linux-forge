```bash
grep -n 'LEGACY_DRIFT_DA167' /opt/data/dbt/models/git.sql
sed -i 's|LEGACY_DRIFT_DA167|raw.git_events|g' /opt/data/dbt/models/git.sql
cat /opt/data/dbt/models/git.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/git.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA167`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
