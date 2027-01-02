```bash
grep -n 'legacy_etl_v1_dag' /opt/data/debezium/git.json
sed -i 's|legacy_etl_v1_dag|cdc-git|g' /opt/data/debezium/git.json
cat /opt/data/debezium/git.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/git.json` contained a drifted/misconfigured value (`legacy_etl_v1_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
