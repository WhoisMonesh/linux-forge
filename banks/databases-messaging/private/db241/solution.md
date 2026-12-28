```bash
grep -n 'LEGACY_DRIFT_DB241' /etc/kafka/configs/images.properties
sed -i 's|LEGACY_DRIFT_DB241|log.retention.hours=168|g' /etc/kafka/configs/images.properties
cat /etc/kafka/configs/images.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/images.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB241`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
