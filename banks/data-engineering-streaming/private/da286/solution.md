```bash
grep -n 'LEGACY_DRIFT_DA286' /opt/data/debezium/flag.json
sed -i 's|LEGACY_DRIFT_DA286|cdc-flag|g' /opt/data/debezium/flag.json
cat /opt/data/debezium/flag.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/flag.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA286`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
