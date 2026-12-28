```bash
grep -n 'LEGACY_DRIFT_DB230' /etc/kafka/configs/flags.properties
sed -i 's|LEGACY_DRIFT_DB230|log.retention.hours=168|g' /etc/kafka/configs/flags.properties
cat /etc/kafka/configs/flags.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/flags.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB230`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
