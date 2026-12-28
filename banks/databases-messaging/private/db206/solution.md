```bash
grep -n 'LEGACY_DRIFT_DB206' /etc/kafka/configs/audit.properties
sed -i 's|LEGACY_DRIFT_DB206|log.retention.hours=168|g' /etc/kafka/configs/audit.properties
cat /etc/kafka/configs/audit.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/audit.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB206`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
