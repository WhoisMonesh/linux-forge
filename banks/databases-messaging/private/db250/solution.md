```bash
grep -n 'LEGACY_DRIFT_DB250' /etc/kafka/configs/loyalty.properties
sed -i 's|LEGACY_DRIFT_DB250|log.retention.hours=168|g' /etc/kafka/configs/loyalty.properties
cat /etc/kafka/configs/loyalty.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/loyalty.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB250`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
