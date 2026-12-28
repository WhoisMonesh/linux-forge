```bash
grep -n 'LEGACY_DRIFT_DB219' /etc/kafka/configs/dashboard.properties
sed -i 's|LEGACY_DRIFT_DB219|log.retention.hours=168|g' /etc/kafka/configs/dashboard.properties
cat /etc/kafka/configs/dashboard.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/dashboard.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB219`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
