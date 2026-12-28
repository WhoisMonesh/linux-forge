```bash
grep -n 'LEGACY_DRIFT_DB221' /etc/kafka/configs/docs.properties
sed -i 's|LEGACY_DRIFT_DB221|log.retention.hours=168|g' /etc/kafka/configs/docs.properties
cat /etc/kafka/configs/docs.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/docs.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB221`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
