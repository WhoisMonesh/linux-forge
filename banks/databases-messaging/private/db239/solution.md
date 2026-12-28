```bash
grep -n 'LEGACY_DRIFT_DB239' /etc/kafka/configs/hr.properties
sed -i 's|LEGACY_DRIFT_DB239|log.retention.hours=168|g' /etc/kafka/configs/hr.properties
cat /etc/kafka/configs/hr.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/hr.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB239`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
