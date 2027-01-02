```bash
grep -n 'legacy_etl_v1_dag' /opt/data/debezium/adm.json
sed -i 's|legacy_etl_v1_dag|cdc-adm|g' /opt/data/debezium/adm.json
cat /opt/data/debezium/adm.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/adm.json` contained a drifted/misconfigured value (`legacy_etl_v1_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
