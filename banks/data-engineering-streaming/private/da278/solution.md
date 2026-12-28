```bash
grep -n 'LEGACY_DRIFT_DA278' /opt/data/debezium/docs.json
sed -i 's|LEGACY_DRIFT_DA278|cdc-docs|g' /opt/data/debezium/docs.json
cat /opt/data/debezium/docs.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/docs.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA278`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
