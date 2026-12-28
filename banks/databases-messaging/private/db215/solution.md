```bash
grep -n 'LEGACY_DRIFT_DB215' /etc/kafka/configs/checkout.properties
sed -i 's|LEGACY_DRIFT_DB215|log.retention.hours=168|g' /etc/kafka/configs/checkout.properties
cat /etc/kafka/configs/checkout.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/checkout.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB215`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
