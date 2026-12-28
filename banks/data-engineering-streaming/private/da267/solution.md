```bash
grep -n 'LEGACY_DRIFT_DA267' /opt/data/debezium/cert.json
sed -i 's|LEGACY_DRIFT_DA267|cdc-cert|g' /opt/data/debezium/cert.json
cat /opt/data/debezium/cert.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/cert.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA267`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
