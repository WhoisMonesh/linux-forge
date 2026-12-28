```bash
grep -n 'LEGACY_DRIFT_DA288' /opt/data/debezium/form.json
sed -i 's|LEGACY_DRIFT_DA288|cdc-form|g' /opt/data/debezium/form.json
cat /opt/data/debezium/form.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/form.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA288`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
