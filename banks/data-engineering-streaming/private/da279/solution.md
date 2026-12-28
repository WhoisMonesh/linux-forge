```bash
grep -n 'LEGACY_DRIFT_DA279' /opt/data/debezium/edge.json
sed -i 's|LEGACY_DRIFT_DA279|cdc-edge|g' /opt/data/debezium/edge.json
cat /opt/data/debezium/edge.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/edge.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA279`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
