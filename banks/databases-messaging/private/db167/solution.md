```bash
grep -n 'LEGACY_DRIFT_DB167' /etc/rabbitmq/conf.d/config.conf
sed -i 's|LEGACY_DRIFT_DB167|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/config.conf
cat /etc/rabbitmq/conf.d/config.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/config.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB167`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
