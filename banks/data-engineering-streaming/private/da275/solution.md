```bash
grep -n 'LEGACY_DRIFT_DA275' /opt/data/debezium/data.json
sed -i 's|LEGACY_DRIFT_DA275|cdc-data|g' /opt/data/debezium/data.json
cat /opt/data/debezium/data.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/data.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA275`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
