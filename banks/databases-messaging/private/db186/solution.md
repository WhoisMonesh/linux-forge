```bash
grep -n 'LEGACY_DRIFT_DB186' /etc/rabbitmq/conf.d/graphql.conf
sed -i 's|LEGACY_DRIFT_DB186|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/graphql.conf
cat /etc/rabbitmq/conf.d/graphql.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/graphql.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB186`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
