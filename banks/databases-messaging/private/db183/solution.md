```bash
grep -n 'LEGACY_DRIFT_DB183' /etc/rabbitmq/conf.d/fraud.conf
sed -i 's|LEGACY_DRIFT_DB183|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/fraud.conf
cat /etc/rabbitmq/conf.d/fraud.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/fraud.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB183`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
