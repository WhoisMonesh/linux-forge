```bash
grep -n 'LEGACY_DRIFT_DB203' /etc/kafka/configs/analytics.properties
sed -i 's|LEGACY_DRIFT_DB203|log.retention.hours=168|g' /etc/kafka/configs/analytics.properties
cat /etc/kafka/configs/analytics.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/analytics.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB203`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
