```bash
grep -n 'LEGACY_DRIFT_DB205' /etc/kafka/configs/assets.properties
sed -i 's|LEGACY_DRIFT_DB205|log.retention.hours=168|g' /etc/kafka/configs/assets.properties
cat /etc/kafka/configs/assets.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/assets.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB205`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
