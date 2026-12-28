```bash
grep -n 'LEGACY_DRIFT_DB210' /etc/kafka/configs/booking.properties
sed -i 's|LEGACY_DRIFT_DB210|log.retention.hours=168|g' /etc/kafka/configs/booking.properties
cat /etc/kafka/configs/booking.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/booking.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB210`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
