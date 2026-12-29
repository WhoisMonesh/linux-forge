```bash
grep -n 'deprecated_db_param' /etc/kafka/configs/invoice.properties
sed -i 's|deprecated_db_param|log.retention.hours=168|g' /etc/kafka/configs/invoice.properties
cat /etc/kafka/configs/invoice.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/invoice.properties` contained a drifted/misconfigured value (`deprecated_db_param`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
