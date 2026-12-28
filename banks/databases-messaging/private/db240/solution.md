```bash
grep -n 'LEGACY_DRIFT_DB240' /etc/kafka/configs/identity.properties
sed -i 's|LEGACY_DRIFT_DB240|log.retention.hours=168|g' /etc/kafka/configs/identity.properties
cat /etc/kafka/configs/identity.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/identity.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB240`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
