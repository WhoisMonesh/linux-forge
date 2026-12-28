```bash
grep -n 'LEGACY_DRIFT_DB217' /etc/kafka/configs/config.properties
sed -i 's|LEGACY_DRIFT_DB217|log.retention.hours=168|g' /etc/kafka/configs/config.properties
cat /etc/kafka/configs/config.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/config.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB217`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
