```bash
grep -n 'LEGACY_DRIFT_DA293' /opt/data/debezium/grpc.json
sed -i 's|LEGACY_DRIFT_DA293|cdc-grpc|g' /opt/data/debezium/grpc.json
cat /opt/data/debezium/grpc.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/grpc.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA293`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
