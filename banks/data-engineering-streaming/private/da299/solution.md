```bash
grep -n 'LEGACY_DRIFT_DA299' /opt/data/debezium/idx.json
sed -i 's|LEGACY_DRIFT_DA299|cdc-idx|g' /opt/data/debezium/idx.json
cat /opt/data/debezium/idx.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/idx.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA299`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
