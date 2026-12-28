```bash
grep -n 'LEGACY_DRIFT_DB236' /etc/kafka/configs/graphql.properties
sed -i 's|LEGACY_DRIFT_DB236|log.retention.hours=168|g' /etc/kafka/configs/graphql.properties
cat /etc/kafka/configs/graphql.properties
```

**Root cause & fix:** The pre-staged file `/etc/kafka/configs/graphql.properties` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB236`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
