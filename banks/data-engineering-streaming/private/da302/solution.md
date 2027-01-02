```bash
grep -n 'legacy_etl_v1_dag' /opt/data/debezium/inv.json
sed -i 's|legacy_etl_v1_dag|cdc-inv|g' /opt/data/debezium/inv.json
cat /opt/data/debezium/inv.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/inv.json` contained a drifted/misconfigured value (`legacy_etl_v1_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
