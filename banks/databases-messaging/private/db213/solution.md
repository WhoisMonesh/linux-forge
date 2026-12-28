```bash
grep -n 'LEGACY_DRIFT_DB213' /etc/kafka/configs/cdn.properties
sed -i 's|LEGACY_DRIFT_DB213|log.retention.hours=168|g' /etc/kafka/configs/cdn.properties
cat /etc/kafka/configs/cdn.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/cdn.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB213`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
