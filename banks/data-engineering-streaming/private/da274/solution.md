```bash
grep -n 'LEGACY_DRIFT_DA274' /opt/data/debezium/cron.json
sed -i 's|LEGACY_DRIFT_DA274|cdc-cron|g' /opt/data/debezium/cron.json
cat /opt/data/debezium/cron.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/cron.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA274`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
