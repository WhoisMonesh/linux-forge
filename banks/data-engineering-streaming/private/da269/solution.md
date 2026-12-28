```bash
grep -n 'LEGACY_DRIFT_DA269' /opt/data/debezium/ci.json
sed -i 's|LEGACY_DRIFT_DA269|cdc-ci|g' /opt/data/debezium/ci.json
cat /opt/data/debezium/ci.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/ci.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA269`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
