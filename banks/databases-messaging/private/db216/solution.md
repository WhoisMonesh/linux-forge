```bash
grep -n 'LEGACY_DRIFT_DB216' /etc/kafka/configs/cms.properties
sed -i 's|LEGACY_DRIFT_DB216|log.retention.hours=168|g' /etc/kafka/configs/cms.properties
cat /etc/kafka/configs/cms.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/cms.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB216`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
