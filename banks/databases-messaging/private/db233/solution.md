```bash
grep -n 'LEGACY_DRIFT_DB233' /etc/kafka/configs/fraud.properties
sed -i 's|LEGACY_DRIFT_DB233|log.retention.hours=168|g' /etc/kafka/configs/fraud.properties
cat /etc/kafka/configs/fraud.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/fraud.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB233`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
