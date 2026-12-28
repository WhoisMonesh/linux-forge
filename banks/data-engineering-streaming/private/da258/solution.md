```bash
grep -n 'LEGACY_DRIFT_DA258' /opt/data/debezium/batch.json
sed -i 's|LEGACY_DRIFT_DA258|cdc-batch|g' /opt/data/debezium/batch.json
cat /opt/data/debezium/batch.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/batch.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA258`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
