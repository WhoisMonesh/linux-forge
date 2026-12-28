```bash
grep -n 'LEGACY_DRIFT_DB238' /etc/kafka/configs/helpdesk.properties
sed -i 's|LEGACY_DRIFT_DB238|log.retention.hours=168|g' /etc/kafka/configs/helpdesk.properties
cat /etc/kafka/configs/helpdesk.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/helpdesk.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB238`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
