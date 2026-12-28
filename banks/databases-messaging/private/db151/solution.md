```bash
grep -n 'LEGACY_DRIFT_DB151' /etc/rabbitmq/conf.d/accounts.conf
sed -i 's|LEGACY_DRIFT_DB151|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/accounts.conf
cat /etc/rabbitmq/conf.d/accounts.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/accounts.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB151`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
