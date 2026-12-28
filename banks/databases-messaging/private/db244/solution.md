```bash
grep -n 'LEGACY_DRIFT_DB244' /etc/kafka/configs/invoice.properties
sed -i 's|LEGACY_DRIFT_DB244|log.retention.hours=168|g' /etc/kafka/configs/invoice.properties
cat /etc/kafka/configs/invoice.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/invoice.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB244`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
