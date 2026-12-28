```bash
grep -n 'LEGACY_DRIFT_DB201' /etc/kafka/configs/accounts.properties
sed -i 's|LEGACY_DRIFT_DB201|log.retention.hours=168|g' /etc/kafka/configs/accounts.properties
cat /etc/kafka/configs/accounts.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/accounts.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB201`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
