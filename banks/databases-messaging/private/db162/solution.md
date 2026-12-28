```bash
grep -n 'LEGACY_DRIFT_DB162' /etc/rabbitmq/conf.d/catalog.conf
sed -i 's|LEGACY_DRIFT_DB162|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/catalog.conf
cat /etc/rabbitmq/conf.d/catalog.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/catalog.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB162`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
