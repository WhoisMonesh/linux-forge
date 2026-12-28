```bash
grep -n 'LEGACY_DRIFT_DA272' /opt/data/debezium/core.json
sed -i 's|LEGACY_DRIFT_DA272|cdc-core|g' /opt/data/debezium/core.json
cat /opt/data/debezium/core.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/core.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA272`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
