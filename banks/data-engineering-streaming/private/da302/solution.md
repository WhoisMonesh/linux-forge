```bash
grep -n 'LEGACY_DRIFT_DA302' /opt/data/debezium/inv.json
sed -i 's|LEGACY_DRIFT_DA302|cdc-inv|g' /opt/data/debezium/inv.json
cat /opt/data/debezium/inv.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/inv.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA302`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
