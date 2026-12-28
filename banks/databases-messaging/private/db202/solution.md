```bash
grep -n 'LEGACY_DRIFT_DB202' /etc/kafka/configs/admin.properties
sed -i 's|LEGACY_DRIFT_DB202|log.retention.hours=168|g' /etc/kafka/configs/admin.properties
cat /etc/kafka/configs/admin.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/admin.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB202`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
