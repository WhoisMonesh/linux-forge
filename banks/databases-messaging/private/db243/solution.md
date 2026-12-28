```bash
grep -n 'LEGACY_DRIFT_DB243' /etc/kafka/configs/inventory.properties
sed -i 's|LEGACY_DRIFT_DB243|log.retention.hours=168|g' /etc/kafka/configs/inventory.properties
cat /etc/kafka/configs/inventory.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/inventory.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB243`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
