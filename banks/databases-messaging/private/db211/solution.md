```bash
grep -n 'LEGACY_DRIFT_DB211' /etc/kafka/configs/cart.properties
sed -i 's|LEGACY_DRIFT_DB211|log.retention.hours=168|g' /etc/kafka/configs/cart.properties
cat /etc/kafka/configs/cart.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/cart.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB211`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
