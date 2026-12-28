```bash
grep -n 'LEGACY_DRIFT_DA251' /opt/data/debezium/alert.json
sed -i 's|LEGACY_DRIFT_DA251|cdc-alert|g' /opt/data/debezium/alert.json
cat /opt/data/debezium/alert.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/alert.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA251`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
