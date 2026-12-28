```bash
grep -n 'LEGACY_DRIFT_DB204' /etc/kafka/configs/api.properties
sed -i 's|LEGACY_DRIFT_DB204|log.retention.hours=168|g' /etc/kafka/configs/api.properties
cat /etc/kafka/configs/api.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/api.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB204`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
