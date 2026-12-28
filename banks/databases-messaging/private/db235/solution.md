```bash
grep -n 'LEGACY_DRIFT_DB235' /etc/kafka/configs/geo.properties
sed -i 's|LEGACY_DRIFT_DB235|log.retention.hours=168|g' /etc/kafka/configs/geo.properties
cat /etc/kafka/configs/geo.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/geo.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB235`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
