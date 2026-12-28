```bash
grep -n 'LEGACY_DRIFT_DB193' /etc/rabbitmq/conf.d/inventory.conf
sed -i 's|LEGACY_DRIFT_DB193|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/inventory.conf
cat /etc/rabbitmq/conf.d/inventory.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/inventory.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB193`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
