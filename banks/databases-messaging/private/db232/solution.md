```bash
grep -n 'LEGACY_DRIFT_DB232' /etc/kafka/configs/forum.properties
sed -i 's|LEGACY_DRIFT_DB232|log.retention.hours=168|g' /etc/kafka/configs/forum.properties
cat /etc/kafka/configs/forum.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/forum.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB232`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
