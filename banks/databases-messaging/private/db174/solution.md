```bash
grep -n 'LEGACY_DRIFT_DB174' /etc/rabbitmq/conf.d/erp.conf
sed -i 's|LEGACY_DRIFT_DB174|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/erp.conf
cat /etc/rabbitmq/conf.d/erp.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/erp.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB174`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
