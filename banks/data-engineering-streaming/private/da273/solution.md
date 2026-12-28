```bash
grep -n 'LEGACY_DRIFT_DA273' /opt/data/debezium/crm.json
sed -i 's|LEGACY_DRIFT_DA273|cdc-crm|g' /opt/data/debezium/crm.json
cat /opt/data/debezium/crm.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/crm.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA273`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
