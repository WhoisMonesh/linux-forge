```bash
grep -n 'LEGACY_DRIFT_DB223' /etc/kafka/configs/email.properties
sed -i 's|LEGACY_DRIFT_DB223|log.retention.hours=168|g' /etc/kafka/configs/email.properties
cat /etc/kafka/configs/email.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/email.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB223`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
