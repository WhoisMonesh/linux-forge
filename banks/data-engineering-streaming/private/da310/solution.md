```bash
grep -n 'LEGACY_DRIFT_DA310' /opt/data/debezium/meta.json
sed -i 's|LEGACY_DRIFT_DA310|cdc-meta|g' /opt/data/debezium/meta.json
cat /opt/data/debezium/meta.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/meta.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA310`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
