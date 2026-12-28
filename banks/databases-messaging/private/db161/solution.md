```bash
grep -n 'LEGACY_DRIFT_DB161' /etc/rabbitmq/conf.d/cart.conf
sed -i 's|LEGACY_DRIFT_DB161|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/cart.conf
cat /etc/rabbitmq/conf.d/cart.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/cart.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB161`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
