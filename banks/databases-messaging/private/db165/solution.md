```bash
grep -n 'LEGACY_DRIFT_DB165' /etc/rabbitmq/conf.d/checkout.conf
sed -i 's|LEGACY_DRIFT_DB165|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/checkout.conf
cat /etc/rabbitmq/conf.d/checkout.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/checkout.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB165`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
