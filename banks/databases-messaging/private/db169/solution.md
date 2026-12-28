```bash
grep -n 'LEGACY_DRIFT_DB169' /etc/rabbitmq/conf.d/dashboard.conf
sed -i 's|LEGACY_DRIFT_DB169|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/dashboard.conf
cat /etc/rabbitmq/conf.d/dashboard.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/dashboard.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB169`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
