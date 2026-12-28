```bash
grep -n 'LEGACY_DRIFT_DB198' /etc/rabbitmq/conf.d/legal.conf
sed -i 's|LEGACY_DRIFT_DB198|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/legal.conf
cat /etc/rabbitmq/conf.d/legal.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/legal.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB198`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
