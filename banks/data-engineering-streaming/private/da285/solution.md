```bash
grep -n 'LEGACY_DRIFT_DA285' /opt/data/debezium/fin.json
sed -i 's|LEGACY_DRIFT_DA285|cdc-fin|g' /opt/data/debezium/fin.json
cat /opt/data/debezium/fin.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/fin.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA285`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
