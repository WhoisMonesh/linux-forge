```bash
grep -n 'LEGACY_DRIFT_DB184' /etc/rabbitmq/conf.d/gateway.conf
sed -i 's|LEGACY_DRIFT_DB184|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/gateway.conf
cat /etc/rabbitmq/conf.d/gateway.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/gateway.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB184`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
