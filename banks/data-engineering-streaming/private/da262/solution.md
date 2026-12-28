```bash
grep -n 'LEGACY_DRIFT_DA262' /opt/data/debezium/bus.json
sed -i 's|LEGACY_DRIFT_DA262|cdc-bus|g' /opt/data/debezium/bus.json
cat /opt/data/debezium/bus.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/bus.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA262`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
