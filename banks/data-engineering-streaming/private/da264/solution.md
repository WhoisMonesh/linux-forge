```bash
grep -n 'LEGACY_DRIFT_DA264' /opt/data/debezium/calc.json
sed -i 's|LEGACY_DRIFT_DA264|cdc-calc|g' /opt/data/debezium/calc.json
cat /opt/data/debezium/calc.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/calc.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA264`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
