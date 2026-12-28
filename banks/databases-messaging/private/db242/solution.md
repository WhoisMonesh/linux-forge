```bash
grep -n 'LEGACY_DRIFT_DB242' /etc/kafka/configs/ingest.properties
sed -i 's|LEGACY_DRIFT_DB242|log.retention.hours=168|g' /etc/kafka/configs/ingest.properties
cat /etc/kafka/configs/ingest.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/ingest.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB242`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
