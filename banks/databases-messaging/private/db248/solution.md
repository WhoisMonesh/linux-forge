```bash
grep -n 'LEGACY_DRIFT_DB248' /etc/kafka/configs/legal.properties
sed -i 's|LEGACY_DRIFT_DB248|log.retention.hours=168|g' /etc/kafka/configs/legal.properties
cat /etc/kafka/configs/legal.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/legal.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB248`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
