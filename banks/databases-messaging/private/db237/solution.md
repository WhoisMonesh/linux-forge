```bash
grep -n 'LEGACY_DRIFT_DB237' /etc/kafka/configs/grpc.properties
sed -i 's|LEGACY_DRIFT_DB237|log.retention.hours=168|g' /etc/kafka/configs/grpc.properties
cat /etc/kafka/configs/grpc.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/grpc.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB237`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
