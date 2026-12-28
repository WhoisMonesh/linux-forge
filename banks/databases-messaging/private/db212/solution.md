```bash
grep -n 'LEGACY_DRIFT_DB212' /etc/kafka/configs/catalog.properties
sed -i 's|LEGACY_DRIFT_DB212|log.retention.hours=168|g' /etc/kafka/configs/catalog.properties
cat /etc/kafka/configs/catalog.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/catalog.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB212`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
