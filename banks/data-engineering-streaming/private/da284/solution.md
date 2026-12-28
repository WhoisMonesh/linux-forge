```bash
grep -n 'LEGACY_DRIFT_DA284' /opt/data/debezium/file.json
sed -i 's|LEGACY_DRIFT_DA284|cdc-file|g' /opt/data/debezium/file.json
cat /opt/data/debezium/file.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/file.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA284`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
