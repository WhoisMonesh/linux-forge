```bash
grep -n 'legacy_etl_v1_dag' /opt/data/debezium/meta.json
sed -i 's|legacy_etl_v1_dag|cdc-meta|g' /opt/data/debezium/meta.json
cat /opt/data/debezium/meta.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/meta.json` contained a drifted/misconfigured value (`legacy_etl_v1_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
