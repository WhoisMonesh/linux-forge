```bash
grep -n 'LEGACY_DRIFT_DB209' /etc/kafka/configs/blog.properties
sed -i 's|LEGACY_DRIFT_DB209|log.retention.hours=168|g' /etc/kafka/configs/blog.properties
cat /etc/kafka/configs/blog.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/blog.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB209`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
