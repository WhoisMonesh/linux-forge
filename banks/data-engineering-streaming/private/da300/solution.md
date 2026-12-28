```bash
grep -n 'LEGACY_DRIFT_DA300' /opt/data/debezium/img.json
sed -i 's|LEGACY_DRIFT_DA300|cdc-img|g' /opt/data/debezium/img.json
cat /opt/data/debezium/img.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/img.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA300`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
