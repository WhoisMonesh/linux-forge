```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/cron.json
sed -i 's|old_pipeline_dag|cdc-cron|g' /opt/data/debezium/cron.json
cat /opt/data/debezium/cron.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/cron.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
