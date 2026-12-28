```bash
grep -n 'LEGACY_DRIFT_DB249' /etc/kafka/configs/links.properties
sed -i 's|LEGACY_DRIFT_DB249|log.retention.hours=168|g' /etc/kafka/configs/links.properties
cat /etc/kafka/configs/links.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/links.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB249`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
