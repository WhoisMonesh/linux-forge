```bash
grep -n 'LEGACY_DRIFT_DB179' /etc/rabbitmq/conf.d/finance.conf
sed -i 's|LEGACY_DRIFT_DB179|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/finance.conf
cat /etc/rabbitmq/conf.d/finance.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/finance.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB179`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
