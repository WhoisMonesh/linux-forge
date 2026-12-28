```bash
grep -n 'LEGACY_DRIFT_DA280' /opt/data/debezium/etl.json
sed -i 's|LEGACY_DRIFT_DA280|cdc-etl|g' /opt/data/debezium/etl.json
cat /opt/data/debezium/etl.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/etl.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA280`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
