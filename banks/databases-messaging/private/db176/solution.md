```bash
grep -n 'LEGACY_DRIFT_DB176' /etc/rabbitmq/conf.d/export.conf
sed -i 's|LEGACY_DRIFT_DB176|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/export.conf
cat /etc/rabbitmq/conf.d/export.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/export.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB176`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
