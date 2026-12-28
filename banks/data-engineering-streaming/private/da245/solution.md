```bash
grep -n 'LEGACY_DRIFT_DA245' /opt/data/clickhouse/mail.sql
sed -i 's|LEGACY_DRIFT_DA245|mail_logs|g' /opt/data/clickhouse/mail.sql
cat /opt/data/clickhouse/mail.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/mail.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA245`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
