```bash
grep -n 'LEGACY_DRIFT_DB247' /etc/kafka/configs/ledger.properties
sed -i 's|LEGACY_DRIFT_DB247|log.retention.hours=168|g' /etc/kafka/configs/ledger.properties
cat /etc/kafka/configs/ledger.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/ledger.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB247`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
