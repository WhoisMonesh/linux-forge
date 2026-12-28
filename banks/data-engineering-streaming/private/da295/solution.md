```bash
grep -n 'LEGACY_DRIFT_DA295' /opt/data/debezium/ha.json
sed -i 's|LEGACY_DRIFT_DA295|cdc-ha|g' /opt/data/debezium/ha.json
cat /opt/data/debezium/ha.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/ha.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA295`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
