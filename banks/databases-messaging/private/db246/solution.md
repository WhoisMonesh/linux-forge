```bash
grep -n 'LEGACY_DRIFT_DB246' /etc/kafka/configs/kiosk.properties
sed -i 's|LEGACY_DRIFT_DB246|log.retention.hours=168|g' /etc/kafka/configs/kiosk.properties
cat /etc/kafka/configs/kiosk.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/kiosk.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB246`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
