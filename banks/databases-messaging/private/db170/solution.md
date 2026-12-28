```bash
grep -n 'LEGACY_DRIFT_DB170' /etc/rabbitmq/conf.d/data.conf
sed -i 's|LEGACY_DRIFT_DB170|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/data.conf
cat /etc/rabbitmq/conf.d/data.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/data.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB170`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
