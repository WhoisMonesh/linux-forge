```bash
grep -n 'LEGACY_DRIFT_DA308' /opt/data/debezium/map.json
sed -i 's|LEGACY_DRIFT_DA308|cdc-map|g' /opt/data/debezium/map.json
cat /opt/data/debezium/map.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/map.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA308`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
