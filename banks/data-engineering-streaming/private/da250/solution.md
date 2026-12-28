```bash
grep -n 'LEGACY_DRIFT_DA250' /opt/data/debezium/adm.json
sed -i 's|LEGACY_DRIFT_DA250|cdc-adm|g' /opt/data/debezium/adm.json
cat /opt/data/debezium/adm.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/adm.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA250`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
