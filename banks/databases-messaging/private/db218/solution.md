```bash
grep -n 'LEGACY_DRIFT_DB218' /etc/kafka/configs/crm.properties
sed -i 's|LEGACY_DRIFT_DB218|log.retention.hours=168|g' /etc/kafka/configs/crm.properties
cat /etc/kafka/configs/crm.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/crm.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB218`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
