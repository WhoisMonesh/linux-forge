```bash
grep -n 'LEGACY_DRIFT_DB208' /etc/kafka/configs/billing.properties
sed -i 's|LEGACY_DRIFT_DB208|log.retention.hours=168|g' /etc/kafka/configs/billing.properties
cat /etc/kafka/configs/billing.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/billing.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB208`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
