```bash
grep -n 'LEGACY_DRIFT_DA294' /opt/data/debezium/gw.json
sed -i 's|LEGACY_DRIFT_DA294|cdc-gw|g' /opt/data/debezium/gw.json
cat /opt/data/debezium/gw.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/gw.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA294`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
