```bash
grep -n 'autovacuum_off' /etc/kafka/configs/downloads.properties
sed -i 's|autovacuum_off|log.retention.hours=168|g' /etc/kafka/configs/downloads.properties
cat /etc/kafka/configs/downloads.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/downloads.properties` contained a drifted/misconfigured value (`autovacuum_off`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
