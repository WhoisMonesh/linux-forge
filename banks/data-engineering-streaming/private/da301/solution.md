```bash
grep -n 'LEGACY_DRIFT_DA301' /opt/data/debezium/ing.json
sed -i 's|LEGACY_DRIFT_DA301|cdc-ing|g' /opt/data/debezium/ing.json
cat /opt/data/debezium/ing.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/ing.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA301`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
