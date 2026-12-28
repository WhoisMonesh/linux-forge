```bash
grep -n 'LEGACY_DRIFT_DB220' /etc/kafka/configs/data.properties
sed -i 's|LEGACY_DRIFT_DB220|log.retention.hours=168|g' /etc/kafka/configs/data.properties
cat /etc/kafka/configs/data.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/data.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB220`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
