```bash
grep -n 'LEGACY_DRIFT_DB190' /etc/rabbitmq/conf.d/identity.conf
sed -i 's|LEGACY_DRIFT_DB190|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/identity.conf
cat /etc/rabbitmq/conf.d/identity.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/identity.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB190`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
