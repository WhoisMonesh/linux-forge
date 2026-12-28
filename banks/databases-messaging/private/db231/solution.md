```bash
grep -n 'LEGACY_DRIFT_DB231' /etc/kafka/configs/forms.properties
sed -i 's|LEGACY_DRIFT_DB231|log.retention.hours=168|g' /etc/kafka/configs/forms.properties
cat /etc/kafka/configs/forms.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/forms.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB231`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
