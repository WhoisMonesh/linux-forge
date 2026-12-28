```bash
grep -n 'LEGACY_DRIFT_DA125' /opt/data/dbt/models/acct.sql
sed -i 's|LEGACY_DRIFT_DA125|raw.acct_events|g' /opt/data/dbt/models/acct.sql
cat /opt/data/dbt/models/acct.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/acct.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA125`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
