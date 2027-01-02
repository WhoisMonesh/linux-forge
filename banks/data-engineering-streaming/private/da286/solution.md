```bash
grep -n 'legacy_etl_v1_dag' /opt/data/debezium/flag.json
sed -i 's|legacy_etl_v1_dag|cdc-flag|g' /opt/data/debezium/flag.json
cat /opt/data/debezium/flag.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/flag.json` contained a drifted/misconfigured value (`legacy_etl_v1_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
