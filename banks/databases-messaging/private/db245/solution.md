```bash
grep -n 'LEGACY_DRIFT_DB245' /etc/kafka/configs/jobs.properties
sed -i 's|LEGACY_DRIFT_DB245|log.retention.hours=168|g' /etc/kafka/configs/jobs.properties
cat /etc/kafka/configs/jobs.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/jobs.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB245`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
