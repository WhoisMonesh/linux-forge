```bash
grep -n 'LEGACY_DRIFT_DA257' /opt/data/debezium/bak.json
sed -i 's|LEGACY_DRIFT_DA257|cdc-bak|g' /opt/data/debezium/bak.json
cat /opt/data/debezium/bak.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/bak.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA257`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
