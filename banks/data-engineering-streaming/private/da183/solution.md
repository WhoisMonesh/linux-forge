```bash
grep -n 'LEGACY_DRIFT_DA183' /opt/data/dbt/models/mail.sql
sed -i 's|LEGACY_DRIFT_DA183|raw.mail_events|g' /opt/data/dbt/models/mail.sql
cat /opt/data/dbt/models/mail.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/mail.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA183`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
