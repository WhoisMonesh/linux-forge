```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/gql.json
sed -i 's|old_pipeline_dag|cdc-gql|g' /opt/data/debezium/gql.json
cat /opt/data/debezium/gql.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/gql.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
