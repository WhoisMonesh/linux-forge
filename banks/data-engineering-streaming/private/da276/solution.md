```bash
grep -n 'LEGACY_DRIFT_DA276' /opt/data/debezium/db.json
sed -i 's|LEGACY_DRIFT_DA276|cdc-db|g' /opt/data/debezium/db.json
cat /opt/data/debezium/db.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/db.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA276`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
