```bash
grep -n 'LEGACY_DRIFT_DA206' /opt/data/clickhouse/chat.sql
sed -i 's|LEGACY_DRIFT_DA206|chat_logs|g' /opt/data/clickhouse/chat.sql
cat /opt/data/clickhouse/chat.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/chat.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA206`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
