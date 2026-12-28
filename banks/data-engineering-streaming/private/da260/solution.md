```bash
grep -n 'LEGACY_DRIFT_DA260' /opt/data/debezium/blob.json
sed -i 's|LEGACY_DRIFT_DA260|cdc-blob|g' /opt/data/debezium/blob.json
cat /opt/data/debezium/blob.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/blob.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA260`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
