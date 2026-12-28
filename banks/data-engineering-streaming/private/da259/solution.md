```bash
grep -n 'LEGACY_DRIFT_DA259' /opt/data/debezium/bill.json
sed -i 's|LEGACY_DRIFT_DA259|cdc-bill|g' /opt/data/debezium/bill.json
cat /opt/data/debezium/bill.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/bill.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA259`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
