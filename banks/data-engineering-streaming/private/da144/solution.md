```bash
grep -n 'LEGACY_DRIFT_DA144' /opt/data/dbt/models/chat.sql
sed -i 's|LEGACY_DRIFT_DA144|raw.chat_events|g' /opt/data/dbt/models/chat.sql
cat /opt/data/dbt/models/chat.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/chat.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA144`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
