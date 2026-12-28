```bash
grep -n 'LEGACY_DRIFT_DA287' /opt/data/debezium/flow.json
sed -i 's|LEGACY_DRIFT_DA287|cdc-flow|g' /opt/data/debezium/flow.json
cat /opt/data/debezium/flow.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/flow.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA287`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
