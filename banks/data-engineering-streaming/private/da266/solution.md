```bash
grep -n 'LEGACY_DRIFT_DA266' /opt/data/debezium/cdn.json
sed -i 's|LEGACY_DRIFT_DA266|cdc-cdn|g' /opt/data/debezium/cdn.json
cat /opt/data/debezium/cdn.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/cdn.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA266`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
