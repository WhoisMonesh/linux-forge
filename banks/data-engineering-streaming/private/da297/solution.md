```bash
grep -n 'LEGACY_DRIFT_DA297' /opt/data/debezium/hr.json
sed -i 's|LEGACY_DRIFT_DA297|cdc-hr|g' /opt/data/debezium/hr.json
cat /opt/data/debezium/hr.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/hr.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA297`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
