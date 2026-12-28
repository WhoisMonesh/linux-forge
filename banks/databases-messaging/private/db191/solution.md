```bash
grep -n 'LEGACY_DRIFT_DB191' /etc/rabbitmq/conf.d/images.conf
sed -i 's|LEGACY_DRIFT_DB191|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/images.conf
cat /etc/rabbitmq/conf.d/images.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/images.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB191`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
