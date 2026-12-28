```bash
grep -n 'LEGACY_DRIFT_DA253' /opt/data/debezium/app.json
sed -i 's|LEGACY_DRIFT_DA253|cdc-app|g' /opt/data/debezium/app.json
cat /opt/data/debezium/app.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/app.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA253`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
