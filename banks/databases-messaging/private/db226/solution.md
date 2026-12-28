```bash
grep -n 'LEGACY_DRIFT_DB226' /etc/kafka/configs/export.properties
sed -i 's|LEGACY_DRIFT_DB226|log.retention.hours=168|g' /etc/kafka/configs/export.properties
cat /etc/kafka/configs/export.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/export.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB226`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
