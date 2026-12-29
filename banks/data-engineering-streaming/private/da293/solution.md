```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/grpc.json
sed -i 's|old_pipeline_dag|cdc-grpc|g' /opt/data/debezium/grpc.json
cat /opt/data/debezium/grpc.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/grpc.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
