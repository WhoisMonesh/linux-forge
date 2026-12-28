```bash
grep -n 'LEGACY_DRIFT_DA263' /opt/data/debezium/cache.json
sed -i 's|LEGACY_DRIFT_DA263|cdc-cache|g' /opt/data/debezium/cache.json
cat /opt/data/debezium/cache.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/cache.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA263`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
