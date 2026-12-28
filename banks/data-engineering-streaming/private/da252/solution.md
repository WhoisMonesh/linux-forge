```bash
grep -n 'LEGACY_DRIFT_DA252' /opt/data/debezium/api.json
sed -i 's|LEGACY_DRIFT_DA252|cdc-api|g' /opt/data/debezium/api.json
cat /opt/data/debezium/api.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/api.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA252`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
