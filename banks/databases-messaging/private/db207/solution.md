```bash
grep -n 'LEGACY_DRIFT_DB207' /etc/kafka/configs/auth.properties
sed -i 's|LEGACY_DRIFT_DB207|log.retention.hours=168|g' /etc/kafka/configs/auth.properties
cat /etc/kafka/configs/auth.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/auth.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB207`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
