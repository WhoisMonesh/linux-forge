```bash
grep -n 'LEGACY_DRIFT_DA290' /opt/data/debezium/geo.json
sed -i 's|LEGACY_DRIFT_DA290|cdc-geo|g' /opt/data/debezium/geo.json
cat /opt/data/debezium/geo.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/geo.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA290`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
