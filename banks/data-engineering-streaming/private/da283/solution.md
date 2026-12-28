```bash
grep -n 'LEGACY_DRIFT_DA283' /opt/data/debezium/fed.json
sed -i 's|LEGACY_DRIFT_DA283|cdc-fed|g' /opt/data/debezium/fed.json
cat /opt/data/debezium/fed.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/fed.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA283`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
