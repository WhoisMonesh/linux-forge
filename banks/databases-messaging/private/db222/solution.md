```bash
grep -n 'LEGACY_DRIFT_DB222' /etc/kafka/configs/downloads.properties
sed -i 's|LEGACY_DRIFT_DB222|log.retention.hours=168|g' /etc/kafka/configs/downloads.properties
cat /etc/kafka/configs/downloads.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/downloads.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB222`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
