```bash
grep -n 'LEGACY_DRIFT_DB229' /etc/kafka/configs/finance.properties
sed -i 's|LEGACY_DRIFT_DB229|log.retention.hours=168|g' /etc/kafka/configs/finance.properties
cat /etc/kafka/configs/finance.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/finance.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB229`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
