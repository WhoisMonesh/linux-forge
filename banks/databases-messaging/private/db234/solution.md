```bash
grep -n 'LEGACY_DRIFT_DB234' /etc/kafka/configs/gateway.properties
sed -i 's|LEGACY_DRIFT_DB234|log.retention.hours=168|g' /etc/kafka/configs/gateway.properties
cat /etc/kafka/configs/gateway.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/gateway.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB234`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
